<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: New-PublicFunctions.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2025-11-01
        EMAIL:   celerium@Celerium.org
        Updated: 2026-11-21

    TODO:

.SYNOPSIS
    Generates the public functions from the SentinelOne swagger spec

.DESCRIPTION
    The New-PublicFunctions.ps1 script reads the SentinelOne swagger (openapi 2.0) json file
    (docs\SentinelOne-<version>.json) and generates a public function for every endpoint in the spec

    - GET endpoints are generated as Get- functions
    - POST, PUT, & PATCH endpoints are generated as Set- functions & DELETE endpoints as Remove- functions
      (a POST & PUT of the same path get the method added to the name)
    - An endpoint & its single item endpoint (/accounts & /accounts/{account_id}) with the same method
      are combined into one function that uses the parameter sets 'List' & 'ById'. The original function
      names of the combined endpoints are kept as aliases

    - Endpoints that download a file (agent packages & fetched files) get an -OutFile parameter

    Every function that is not a read-only GET function is a "write" function. Write functions support
    -WhatIf & -Confirm (ConfirmImpact High)

    The script never deletes a file. Files in the Public folder that are no longer generated are moved to
    the archive folder (build\Archive\<date>) so nothing is lost

    The script also keeps the following files in sync with the generated functions:
        - Celerium.SentinelOne.psd1 (NestedModules, FunctionsToExport, & AliasesToExport)
        - docs\endpoints.csv (every endpoint in the spec, regardless of method)

.PARAMETER ModuleName
    The name of the module to generate functions for

    Example: Celerium.SentinelOne

.PARAMETER JsonSpec
    Path to the SentinelOne swagger json file

    By default the newest (highest version) SentinelOne-<version>.json file in the docs folder is used

.PARAMETER GitHubPageUri
    Base uri of the GitHub pages site which is used for the help .LINK values

.EXAMPLE
    .\New-PublicFunctions.ps1

    Regenerates every public function, the module manifest entries, & the endpoints.csv file

.EXAMPLE
    .\New-PublicFunctions.ps1 -WhatIf

    Shows what would be generated without writing any files

.INPUTS
    N/A

.OUTPUTS
    N/A

.LINK
    https://celerium.org

#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 7.0

#Region     [ Parameters ]

[CmdletBinding(SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$ModuleName = 'Celerium.SentinelOne',

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$JsonSpec,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$GitHubPageUri = 'https://celerium.github.io/Celerium.SentinelOne'
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$StartDate = Get-Date

#Region     [ Prerequisites ]

$RootPath       = Split-Path -Path $PSScriptRoot -Parent
$ModulePath     = Join-Path -Path $RootPath -ChildPath $ModuleName
$PublicPath     = Join-Path -Path $ModulePath -ChildPath 'Public'
$PrivatePath    = Join-Path -Path $ModulePath -ChildPath 'Private'
$ManifestPath   = Join-Path -Path $ModulePath -ChildPath "$ModuleName.psd1"
$CsvPath        = Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'docs') -ChildPath 'endpoints.csv'
$ArchivePath    = Join-Path -Path (Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'build') -ChildPath 'Archive') -ChildPath (Get-Date -Format 'yyyyMMdd-HHmmss')

if (-not $JsonSpec) {

    # The newest (highest version) SentinelOne-<version>.json file in the docs folder is used
    $SpecFiles = @(Get-ChildItem -Path (Join-Path -Path $RootPath -ChildPath 'docs') -Filter 'SentinelOne-*.json' -File -ErrorAction SilentlyContinue | ForEach-Object {
        $Text = $_.BaseName -replace '^SentinelOne-v?', ''
        if ($Text -match '^\d+$') { $Text += '.0' }
        $Parsed = $null
        [PSCustomObject]@{ File = $_; Version = if ([System.Version]::TryParse($Text, [ref]$Parsed)) { $Parsed } else { [System.Version]'0.0' } }
    })

    if ($SpecFiles.Count) { $JsonSpec = ($SpecFiles | Sort-Object -Property Version, @{ Expression = { $_.File.LastWriteTime } } -Descending | Select-Object -First 1).File.FullName }
    else { $JsonSpec = Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'docs') -ChildPath 'SentinelOne-v2.1.json' }

}
if (-not (Test-Path -Path $JsonSpec -PathType Leaf)) { throw "The swagger spec was not found at [ $JsonSpec ]" }

# GET endpoints that are listed in the spec but change data, these are generated as write functions that use the GET method
$DestructiveGetEndpoints = @{
    '/web/api/v2.1/cnapp/vcs/integration/{integrationId}/offboarding' = 'Remove'
}

# Single item endpoints that are not combined with their list endpoint, which keeps the public API of version 1.0
# (the 1.0 generator did not sort the endpoints, so these endpoints were never combined)
$KeepSeparate = @(
    'Get-SentinelOneHyperAutomateCustomIntegrationImportExportExportById'
    'Get-SentinelOneRbacRoleById'
    'Get-SentinelOneRemoteOpsForensicsCollectionProfilesById'
)

# GET endpoints that download a file, they get an -OutFile parameter & the file is returned as a byte array without it
$FileDownloadPattern = '^/web/api/v2\.1/agents/\{agent_id\}/uploads/\{activity_id\}$|^/web/api/v2\.1/update/agent/download/'

# GET endpoints that return secrets or credentials
$SensitivePattern = 'passphrase|uninstall-password|/token$|api-token-details|login/by-token|partner-key|sp-cert/download|agent-artifacts/token'

# Public functions that are used by the example scripts
$ExampleMap = @{
    'Get-SentinelOneAccounts'           = 'Invoke-SiteOverviewExample'
    'Get-SentinelOneSites'              = 'Invoke-SiteOverviewExample'
    'Get-SentinelOneAgentsCount'        = 'Invoke-SiteOverviewExample'
    'Get-SentinelOneThreats'            = 'Invoke-SiteOverviewExample'
    'Get-SentinelOneAgents'             = 'Invoke-AgentInventoryExample'
    'Get-SentinelOneApplicationManagementInventory' = 'Invoke-AgentInventoryExample'
}

$CommonParameters = 'Verbose','Debug','ErrorAction','WarningAction','InformationAction','ErrorVariable','WarningVariable','InformationVariable','OutVariable','OutBuffer','PipelineVariable','ProgressAction','WhatIf','Confirm','AllResults','Raw','OutFile'
$AutomaticVariables = 'Input','Args','This','Error','Host','Home','Pid','Pwd','Event','Sender','Matches','Profile','ForEach','Switch','PSItem','Null','True','False','Headers','Data'

$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)

#EndRegion  [ Prerequisites ]

#Region     [ Helper Functions ]

function ConvertTo-PascalCase {
    param ([string]$Text)
    $Parts = $Text -split '[^A-Za-z0-9]+' | Where-Object { $_ }
    -join ($Parts | ForEach-Object { $_.Substring(0,1).ToUpper() + $_.Substring(1) })
}

function ConvertTo-ApiName {
    # The API name that a PascalCase parameter maps to when it is not listed in a -NameMap
    param ([string]$Text)
    $Text.Substring(0,1).ToLowerInvariant() + $Text.Substring(1)
}

function ConvertTo-HelpText {
    param ([string]$Text)

    if (-not $Text) { return '' }

    $Text = $Text -replace '(?i)<br\s*/?>', "`n"
    $Text = $Text -replace '(?i)</?(p|li|ul|ol|div|h\d|pre|table|tr|thead|tbody)(\s[^>]*)?/?>', "`n"
    $Text = $Text -replace '(?i)</?(b|i|u|a|span|code|strong|em|td|th)(\s[^>]*)?/?>', ''
    $Text = $Text -replace '&nbsp;', ' ' -replace '&lt;', '<' -replace '&gt;', '>' -replace '&quot;', '"' -replace '&#39;', "'" -replace '&amp;', '&'
    $Text = $Text -replace "[\u2018\u2019]", "'" -replace '[\u201C\u201D]', '"' -replace '[\u2013\u2014]', '-' -replace '\u2026', '...'
    $Text = $Text -replace '[^\x00-\x7F]', '?'
    $Text = $Text -replace '#>', '# >' -replace '<#', '< #'
    $Text = $Text -replace '`', "'"
    $Text = $Text -replace "`r", ''

    $Lines = foreach ($Line in ($Text -split "`n")) {
        $Line = $Line.Trim() -replace '\s{2,}', ' '
        # A leading .WORD would be read as a help keyword
        $Line -replace '^\.(?=[A-Za-z])', 'Note: .'
    }

    $Result = New-Object System.Collections.Generic.List[string]
    foreach ($Line in $Lines) {
        if ($Line -eq '' -and ($Result.Count -eq 0 -or $Result[$Result.Count - 1] -eq '')) { continue }
        $Result.Add($Line)
    }
    while ($Result.Count -gt 0 -and $Result[$Result.Count - 1] -eq '') { $Result.RemoveAt($Result.Count - 1) }

    return ($Result -join "`n")
}

function Format-HelpBlock {
    param ([string]$Text, [int]$Indent = 8)
    $Pad = ' ' * $Indent
    (($Text -split "`n") | ForEach-Object { if ($_ -eq '') { '' } else { $Pad + $_ } }) -join "`n"
}

function ConvertTo-CategoryName {
    param ([string]$Tag)

    $Map = @(
        @('^Inventory',                     'Inventory'),
        @('^Identity',                      'Identity'),
        @('^Application Control',           'ApplicationControl'),
        @('^Application Management',        'ApplicationManagement'),
        @('^Application Risk',              'ApplicationRisk'),
        @('^Applications? Catalog',         'Marketplace'),
        @('^Graph Query',                   'GraphQuery'),
        @('^(Network Discovery|Sentinel Deploy)', 'NetworkDiscovery'),
        @('^Remote ?Ops',                   'RemoteOps'),
        @('^Exclusions',                    'Exclusions'),
        @('^Default Reports',               'Reports'),
        @('^Unprotected Endpoints',         'UnprotectedEndpoints'),
        @('^Platform Detection Rules',      'DetectionRules'),
        @('^Custom Detection Rule',         'DetectionRules'),
        @('^Agents Repository',             'Agents'),
        @('^Cloud (Funnel|Resources)',      'Cloud'),
        @('^Live Updates',                  'Updates'),
        @('^Service Users',                 'Users'),
        @('^Dynamic tag rules',             'Tags')
    )

    foreach ($Entry in $Map) { if ($Tag -match $Entry[0]) { return $Entry[1] } }
    return (ConvertTo-PascalCase -Text $Tag)
}

function ConvertTo-FunctionNoun {
    param (
        [string]$Path,
        [bool]$InlineParameters
    )

    $Segments = $Path.Trim('/') -split '/'

    # Keep a short prefix for apis that do not live under /web/api/v2.1
    $Prefix = @()
    if ($Segments.Count -ge 3 -and $Segments[0] -eq 'web' -and $Segments[1] -eq 'api') { $Segments = @($Segments | Select-Object -Skip 3) }
    elseif ($Segments[0] -eq 'sdl') { $Prefix = @('Sdl'); $Segments = @($Segments | Select-Object -Skip 3) }

    $Parts  = [System.Collections.Generic.List[string]]::new()
    foreach ($Prefixed in $Prefix) { $Parts.Add($Prefixed) }

    $Last   = $Segments.Count - 1
    $Index  = 0
    $Previous = ''

    foreach ($Segment in $Segments) {

        if ($Segment -match '^\{(.+)\}$') {

            $ParamName = $Matches[1]
            if ($Index -eq $Last -or $InlineParameters) {
                if ($ParamName -match '(?i)^(.*[_-])?id$' -and $Index -eq $Last) { $Parts.Add('ById') }
                else { $Parts.Add('By' + (ConvertTo-PascalCase -Text $ParamName)) }
            }

        }
        elseif ($Segment -match '^(api|public)$' -or ($Segment -match '^v\d+(\.\d+)*$' -and $Segments[$Index - 1] -eq 'api')) { }
        else {

            $Name = $Segment -creplace '^get(?=[A-Z])', ''
            $Pascal = ConvertTo-PascalCase -Text $Name
            if ($Pascal -and $Pascal -ne $Previous) { $Parts.Add($Pascal) }
            $Previous = $Pascal

        }

        $Index++

    }

    return ($Parts -join '')
}

function Get-SampleValue {
    param ($Parameter)

    if ($Parameter.Name -eq 'Data') { return '@{}' }
    if ($Parameter.Enum) { return "'$($Parameter.Enum[0])'" }

    switch -Regex ($Parameter.PsType) {
        '^\[bool'       { return '$true' }
        '^\[int64'      { return '10' }
        '^\[double'     { return '1' }
        '^\[datetime'   { return "'2025-01-01T00:00:00Z'" }
        '^\[hashtable'  { return '@{}' }
        '^\[object'     { return '@{}' }
    }

    if ($Parameter.Format -eq 'uuid') { return "'00000000-0000-0000-0000-000000000000'" }
    if ($Parameter.ApiName -match '(?i)hash')   { return "'da39a3ee5e6b4b0d3255bfef95601890afd80709'" }
    if ($Parameter.ApiName -match '(?i)format') { return "'csv'" }
    if ($Parameter.ApiName -match '(?i)id(s)?$') { return "'1234567890'" }

    return "'Example'"
}

function Sort-Ordinal {
    # Culture independent sorting so that Windows, Linux, & macOS generate identical files
    param (
        [object[]]$Items,
        [scriptblock]$Key = { $_ }
    )

    if ($Items.Count -le 1) { return $Items }

    # The items are sorted by index, PowerShell passes a copy of an [object] array to Array.Sort(keys, items)
    # so the items themselves would never be sorted
    $Keys   = [string[]]@($Items | ForEach-Object { "$(& $Key)" })
    $Order  = [int[]]@(0..($Items.Count - 1))
    [System.Array]::Sort($Keys, $Order, [System.StringComparer]::Ordinal)

    return @($Order | ForEach-Object { $Items[$_] })
}

function Resolve-SchemaRef {
    param ($Schema)

    if ($Schema -and $Schema -is [System.Collections.IDictionary] -and $Schema.Contains('$ref')) {
        return $Spec.definitions[($Schema['$ref'] -replace '^#/definitions/', '')]
    }

    return $Schema
}

function Get-BodyHelp {
    # Lists the top level properties of a request body so that the -Data parameter is documented
    param ($Parameter)

    $Schema = Resolve-SchemaRef -Schema $Parameter.schema
    $Lines  = [System.Collections.Generic.List[string]]::new()

    if ($Schema -and $Schema.properties) {

        foreach ($Name in (Sort-Ordinal -Items @($Schema.properties.Keys) | Select-Object -First 30)) {

            $Property   = Resolve-SchemaRef -Schema $Schema.properties[$Name]
            $Type       = if ($Property.type) { $Property.type } elseif ($Property.properties) { 'object' } else { 'any' }
            $Text       = (ConvertTo-HelpText -Text $Property.description) -split "`n" | Select-Object -First 1
            if ($Text.Length -gt 160) { $Text = $Text.Substring(0, 157) + '...' }

            $Lines.Add("- $Name ($Type)$(if ($Text) { ' - ' + $Text })")

            if ($Property.properties) {
                $SubNames = @(Sort-Ordinal -Items @($Property.properties.Keys))
                if ($SubNames.Count) {
                    $Shown = ($SubNames | Select-Object -First 25) -join ', '
                    $Lines.Add("    Properties: $Shown$(if ($SubNames.Count -gt 25) { ', ...' })")
                }
            }

        }

    }

    return ($Lines -join "`n")
}

function Get-FirstWord {
    # Writes are only combined when they do the same kind of work (create, update, etc.)
    param ([string]$Text)

    return (($Text -replace '^\W+', '' -split '\s+' | Select-Object -First 1) + '').ToLowerInvariant()
}

function Get-WriteVerb {
    # GET = Get, POST\PUT\PATCH = Set, DELETE = Remove
    param (
        [string]$Method
    )

    if ($Method -eq 'DELETE') { return 'Remove' }
    return 'Set'
}

function Get-ParameterModel {
    param (
        $Operation,
        [string]$Path
    )

    $Parameters = [System.Collections.Generic.List[object]]::new()

    foreach ($Parameter in @($Operation.parameters)) {

        if ($null -eq $Parameter) { continue }

        $ApiName    = $Parameter.name
        $In         = $Parameter.in

        if ($In -eq 'formData') { continue }

        $Name = if ($In -eq 'body') { 'Data' } else { ConvertTo-PascalCase -Text $ApiName }

        if ($In -eq 'query' -and ($CommonParameters -contains $Name -or $AutomaticVariables -contains $Name)) { $Name = $Name + 'Value' }

        # Query parameters used to keep the underscores of the API name, the old name is kept as an alias
        $LegacyName = if ($In -eq 'query') { ($ApiName -replace '[^A-Za-z0-9_]', '_') + $(if ($Name -cne (ConvertTo-PascalCase -Text $ApiName)) { 'Value' }) }

        $Type   = $Parameter.type
        $Format = $Parameter.format
        $Items  = $Parameter.items
        if (-not $Type -and $Parameter.anyOf) { $Type = 'string' }

        $PsType = if ($In -eq 'body') { '[object]' } else {
            switch ($Type) {
                'integer'   { '[int64]' }
                'number'    { '[double]' }
                'boolean'   { '[bool]' }
                'object'    { '[hashtable]' }
                'array'     {
                    switch ($Items.type) {
                        'integer'   { '[int64[]]' }
                        'number'    { '[double[]]' }
                        'boolean'   { '[bool[]]' }
                        default     { '[string[]]' }
                    }
                }
                default     { if ($Format -eq 'date-time') { '[datetime]' } else { '[string]' } }
            }
        }

        $Enum = if ($Type -eq 'array') { $Items.enum } else { $Parameter.enum }
        $Enum = @($Enum | Where-Object { $null -ne $_ } | ForEach-Object { "$_" } | Select-Object -Unique)
        if ($Enum.Count -gt 0 -and ($Enum | Where-Object { $_ -match "[\r\n]" })) { $Enum = @() }

        $Min = $Parameter.minimum
        $Max = $Parameter.maximum
        $UseRange = ($PsType -in '[int64]','[int64[]]') -and ($null -ne $Min) -and ($null -ne $Max) -and ("$Min" -match '^-?\d+$') -and ("$Max" -match '^-?\d+$')

        if ($In -eq 'body') {
            $Description = "Defines the request body. Accepts a hashtable, an object, or a JSON string"
            $BodyHelp    = Get-BodyHelp -Parameter $Parameter
            if ($BodyHelp) { $Description += "`n`nBody properties:`n$BodyHelp" }
        }
        else { $Description = ConvertTo-HelpText -Text $Parameter.description }
        if (-not $Description) { $Description = "Defines the $ApiName value" }
        if ($In -ne 'body' -and $null -ne $Parameter.default -and "$($Parameter.default)" -ne '' -and $Parameter.default -isnot [System.Collections.IDictionary] -and $Parameter.default -isnot [System.Collections.IList]) {
            $Description += "`n`nDefault value: $($Parameter.default)"
        }

        $Parameters.Add([PSCustomObject]@{
            Name        = $Name
            LegacyName  = $LegacyName
            ApiName     = $ApiName
            In          = $In
            PsType      = $PsType
            Format      = $Format
            Mandatory   = ($In -eq 'path') -or ($Parameter.required -eq $true)
            Enum        = $Enum
            Multi       = ($Parameter.collectionFormat -eq 'multi')
            Range       = if ($UseRange) { @($Min, $Max) } else { $null }
            MaxValue    = $Max
            Description = $Description
        })

    }

    # A few endpoints use a path parameter that the spec does not declare
    foreach ($PathName in ([regex]::Matches($Path, '\{([^}]+)\}') | ForEach-Object { $_.Groups[1].Value })) {
        if (-not ($Parameters | Where-Object { $_.In -eq 'path' -and $_.ApiName -eq $PathName })) {
            $Parameters.Add([PSCustomObject]@{
                Name        = ConvertTo-PascalCase -Text $PathName
                LegacyName  = $null
                ApiName     = $PathName
                In          = 'path'
                PsType      = '[string]'
                Format      = $null
                Mandatory   = $true
                Enum        = @()
                Multi       = $false
                Range       = $null
                MaxValue    = $null
                Description = "Defines the $PathName value"
            })
        }
    }

    $PathParameters = @($Parameters | Where-Object In -eq 'path')

    # A query parameter that shares its name with a path parameter is renamed
    foreach ($Parameter in ($Parameters | Where-Object { $_.In -ne 'path' })) {
        if ($PathParameters | Where-Object { $_.Name -ieq $Parameter.Name }) {
            $Parameter.Name = $Parameter.Name + 'Filter'
            if ($Parameter.LegacyName) { $Parameter.LegacyName = $Parameter.LegacyName + 'Filter' }
        }
    }

    $Header     = @($Parameters | Where-Object In -eq 'header')
    $Body       = @($Parameters | Where-Object In -eq 'body')
    # The query parameters keep the order of the spec, which keeps the (implicit) parameter positions of version 1.0
    $Query      = @($Parameters | Where-Object In -eq 'query')

    return [PSCustomObject]@{
        PathParameters      = $PathParameters
        HeaderParameters    = $Header
        BodyParameter       = $Body
        QueryParameters     = $Query
        IsFile              = ($Operation -and $Path -match $FileDownloadPattern)
        HasCursor           = [bool]($Query | Where-Object { $_.Name -eq 'cursor' })
        LimitParameter      = $Query | Where-Object { $_.Name -eq 'limit' } | Select-Object -First 1
        MultiParameters     = @($Query | Where-Object Multi | ForEach-Object { $_.ApiName })
        RenamedParameters   = @($Query | Where-Object { (ConvertTo-ApiName -Text $_.Name) -cne $_.ApiName })
        OrderedParameters   = @(
                                $PathParameters
                                $Header | Where-Object Mandatory
                                $Body | Where-Object Mandatory
                                $Query | Where-Object Mandatory
                                $Query | Where-Object { -not $_.Mandatory }
                                $Header | Where-Object { -not $_.Mandatory }
                                $Body | Where-Object { -not $_.Mandatory }
                            ) | Where-Object { $_ }
    }
}

function Get-MemberCode {
    # Creates the code that builds the request for one endpoint of a function
    param (
        $Member,
        [string]$Pad
    )

    $Model      = $Member.Model
    $Endpoint   = $Member.Endpoint
    $Lines      = [System.Collections.Generic.List[string]]::new()

    $UriTemplate = $Endpoint.Path
    foreach ($PathParameter in $Model.PathParameters) {
        $UriTemplate = $UriTemplate.Replace("{$($PathParameter.ApiName)}", "`$([System.Uri]::EscapeDataString(`$$($PathParameter.Name)))")
    }
    $Lines.Add("$Pad`$ResourceUri = `"$UriTemplate`"")

    $ExcludeNames = @($Model.PathParameters + $Model.HeaderParameters + $Model.BodyParameter | ForEach-Object { "'$($_.Name)'" })
    $UriCall = "$Pad`$UriParameters = Get-SentinelOneUriParameter -BoundParameter `$PSBoundParameters"
    if ($ExcludeNames.Count) { $UriCall += " -Exclude $($ExcludeNames -join ', ')" }
    if ($Model.RenamedParameters.Count) {
        $UriCall += " -NameMap @{ $(($Model.RenamedParameters | ForEach-Object { "'$($_.Name)' = '$($_.ApiName)'" }) -join '; ') }"
    }
    $Lines.Add($UriCall)

    if ($Model.HasCursor -and $Model.LimitParameter) {
        $PageSize = if ($Model.LimitParameter.MaxValue) { $Model.LimitParameter.MaxValue } else { 1000 }
        $Lines.Add("${Pad}if (`$AllResults -and -not `$PSBoundParameters.ContainsKey('$($Model.LimitParameter.Name)')) { `$UriParameters['$($Model.LimitParameter.ApiName)'] = $PageSize }")
    }

    if ($Model.MultiParameters.Count) {
        $Lines.Add("${Pad}`$MultiValue = @($(($Model.MultiParameters | ForEach-Object { "'$_'" }) -join ', '))")
    }

    foreach ($HeaderParameter in $Model.HeaderParameters) {
        $Lines.Add("${Pad}if (`$PSBoundParameters.ContainsKey('$($HeaderParameter.Name)')) { `$RequestHeaders['$($HeaderParameter.ApiName)'] = `$$($HeaderParameter.Name) }")
    }

    if ($Model.BodyParameter.Count) {
        $Lines.Add("${Pad}if (`$PSBoundParameters.ContainsKey('$($Model.BodyParameter[0].Name)')) { `$HasData = `$true; `$RequestData = `$$($Model.BodyParameter[0].Name) }")
    }

    return $Lines
}

#EndRegion  [ Helper Functions ]

#Region     [ Read Spec ]

Write-Verbose " - (1/5) - $(Get-Date -Format MM-dd-HH:mm) - Reading swagger spec"

$Spec = Get-Content -Path $JsonSpec -Raw | ConvertFrom-Json -AsHashtable -Depth 100

# Private functions, they can not be reused as public function names
$PrivateFiles       = @(Sort-Ordinal -Items @(Get-ChildItem -Path $PrivatePath -Filter '*.ps1' -Recurse) -Key { $_.FullName -replace '\\', '/' })
$PrivateFunctions   = foreach ($File in $PrivateFiles) {
    $Ast = [System.Management.Automation.Language.Parser]::ParseFile($File.FullName, [ref]$null, [ref]$null)
    $Defined = $Ast.EndBlock.Statements | Where-Object { $_ -is [System.Management.Automation.Language.FunctionDefinitionAst] }
    foreach ($Function in $Defined) { [PSCustomObject]@{ Name = $Function.Name; File = $File } }
}

$Endpoints = [System.Collections.Generic.List[object]]::new()

foreach ($Path in (Sort-Ordinal -Items @($Spec.paths.Keys))) {
    foreach ($Method in 'get','post','put','patch','delete') {

        $Operation = $Spec.paths[$Path][$Method]
        if (-not $Operation) { continue }

        $Tag        = if ($Operation.tags) { @($Operation.tags)[0] } else { 'Other' }
        $Summary    = ((ConvertTo-HelpText -Text $Operation.summary) -split "`n")[0]

        $Destructive = ($Method -eq 'get') -and $DestructiveGetEndpoints.ContainsKey($Path)
        $IsWrite     = ($Method -ne 'get') -or $Destructive

        $Verb = if (-not $IsWrite) { 'Get' }
                elseif ($Destructive) { $DestructiveGetEndpoints[$Path] }
                else { Get-WriteVerb -Method $Method.ToUpper() }

        $Endpoints.Add([PSCustomObject]@{
            Path        = $Path
            Method      = $Method.ToUpper()
            Operation   = $Operation
            Tag         = $Tag
            Category    = ConvertTo-CategoryName -Tag $Tag
            Summary     = $Summary
            IsWrite     = $IsWrite
            Destructive = $Destructive
            Verb        = $Verb
            FormData    = [bool](@($Operation.parameters) | Where-Object { $_ -and $_.in -eq 'formData' })
            Function    = $null
            Unit        = $null
            SetName     = $null
        })

    }
}

#EndRegion  [ Read Spec ]

#Region     [ Function Names ]

Write-Verbose " - (2/5) - $(Get-Date -Format MM-dd-HH:mm) - Creating unique function names"

$Reserved = @($PrivateFunctions.Name)

foreach ($Endpoint in $Endpoints) { $Endpoint.Function = "$($Endpoint.Verb)-SentinelOne" + (ConvertTo-FunctionNoun -Path $Endpoint.Path -InlineParameters $false) }

# Paths that only differ by a path parameter need the parameter in the name
$Duplicates = $Endpoints | Group-Object -Property Function | Where-Object { $_.Count -gt 1 -or $_.Name -in $Reserved }
foreach ($Group in $Duplicates) {
    foreach ($Endpoint in $Group.Group) { $Endpoint.Function = "$($Endpoint.Verb)-SentinelOne" + (ConvertTo-FunctionNoun -Path $Endpoint.Path -InlineParameters $true) }
}

# Different methods with the same verb (such as PUT & PATCH) need the method in the name
$Duplicates = $Endpoints | Group-Object -Property Function | Where-Object { $_.Count -gt 1 -or $_.Name -in $Reserved }
foreach ($Group in $Duplicates) {
    if (($Group.Group.Method | Select-Object -Unique).Count -gt 1) {
        foreach ($Endpoint in $Group.Group) { $Endpoint.Function = $Endpoint.Function + (ConvertTo-PascalCase -Text $Endpoint.Method.ToLowerInvariant()) }
    }
}

$Duplicates = $Endpoints | Group-Object -Property Function | Where-Object { $_.Count -gt 1 -or $_.Name -in $Reserved }
foreach ($Group in $Duplicates) {
    foreach ($Endpoint in $Group.Group) { $Endpoint.Function = $Endpoint.Function + (ConvertTo-PascalCase -Text $Endpoint.Tag) }
}

$Duplicates = $Endpoints | Group-Object -Property Function | Where-Object { $_.Count -gt 1 -or $_.Name -in $Reserved }
if ($Duplicates) { throw "Unable to create unique function names for [ $($Duplicates.Name -join ', ') ]" }

#EndRegion  [ Function Names ]

#Region     [ Combine Endpoints ]

Write-Verbose " - (3/5) - $(Get-Date -Format MM-dd-HH:mm) - Combining list & single item endpoints"

foreach ($Endpoint in $Endpoints) {
    $Endpoint | Add-Member -NotePropertyName Model -NotePropertyValue (Get-ParameterModel -Operation $Endpoint.Operation -Path $Endpoint.Path)
}

$Index = @{}
foreach ($Endpoint in $Endpoints) { $Index["$($Endpoint.Method)|$($Endpoint.Verb)|$($Endpoint.Path)"] = $Endpoint }

$Units = [System.Collections.Generic.List[object]]::new()

foreach ($Endpoint in $Endpoints) {

    if ($Endpoint.Unit) { continue }

    $Child  = $null
    $Parent = $Endpoint

    # An endpoint is only combined with its single item endpoint, such as /accounts & /accounts/{account_id}
    if ($Endpoint.Path -notmatch '\{') {

        $Candidates = @($Endpoints | Where-Object {
            -not $_.Unit -and $_.Function -notin $KeepSeparate -and $_.Path -match '^(?<parent>[^{}]+)/\{[^/{}]+\}$' -and $Matches['parent'] -eq $Endpoint.Path -and
            $_.Method -eq $Endpoint.Method -and $_.Verb -eq $Endpoint.Verb -and $_.Category -eq $Endpoint.Category -and $_.Destructive -eq $Endpoint.Destructive -and
            (-not $Endpoint.IsWrite -or $Endpoint.Method -eq 'DELETE' -or (Get-FirstWord -Text $_.Summary) -eq (Get-FirstWord -Text $Endpoint.Summary))
        })

        foreach ($Candidate in $Candidates) {

            # A parameter that is in both endpoints is shared by both parameter sets, unless its type differs
            $Conflicts = @(foreach ($ChildParameter in $Candidate.Model.OrderedParameters) {
                $ParentParameter = $Endpoint.Model.OrderedParameters | Where-Object { $_.Name -ieq $ChildParameter.Name } | Select-Object -First 1
                if ($ParentParameter -and ($ParentParameter.PsType -ne $ChildParameter.PsType -or ($ParentParameter.Enum -join '|') -ne ($ChildParameter.Enum -join '|'))) { $ChildParameter.Name }
                elseif ($ChildParameter.Name -in 'Raw', 'AllResults') { $ChildParameter.Name }
            })

            if ($Conflicts.Count -eq 0) { $Child = $Candidate; break }
            Write-Verbose "Not combining [ $($Candidate.Function) ] into [ $($Endpoint.Function) ], parameters with different types [ $($Conflicts -join ', ') ]"

        }

    }

    $Unit = [PSCustomObject]@{
        Function        = $Parent.Function
        Verb            = $Parent.Verb
        Method          = $Parent.Method
        Category        = $Parent.Category
        IsWrite         = $Parent.IsWrite
        Destructive     = $Parent.Destructive
        Members         = @()
        OldNames        = @()
    }

    $Members = @( [PSCustomObject]@{ Endpoint = $Parent; Model = $Parent.Model; Unit = $Unit; SetName = $null } )

    if ($Child) {
        $Members[0].SetName = 'List'
        $Members += [PSCustomObject]@{ Endpoint = $Child; Model = $Child.Model; Unit = $Unit; SetName = 'ById' }
        $Unit.OldNames      = @($Child.Function)
        $Child.Unit         = $Unit
        $Child.Function     = $Parent.Function
        $Child.SetName      = 'ById'
    }

    $Unit.Members   = $Members
    $Parent.Unit    = $Unit
    $Units.Add($Unit)

}

$Units = @(Sort-Ordinal -Items @($Units) -Key { "$($_.Category)|$($_.Function)" })

#EndRegion  [ Combine Endpoints ]

#Region     [ Generate Functions ]

Write-Verbose " - (4/5) - $(Get-Date -Format MM-dd-HH:mm) - Generating [ $($Units.Count) ] functions"

if ($PSCmdlet.ShouldProcess($PublicPath, 'Prepare the public function folder')) {
    if (-not (Test-Path -Path $PublicPath)) { New-Item -Path $PublicPath -ItemType Directory > $null }
}

$GeneratedFiles = [System.Collections.Generic.List[string]]::new()

foreach ($Unit in $Units) {

    $FunctionName   = $Unit.Function
    $Merged         = $Unit.Members.Count -gt 1
    $Members        = $Unit.Members
    $AllModels      = @($Members.Model)

    $AllNames       = @($AllModels.OrderedParameters.Name)
    $AnyCursor      = [bool]($AllModels | Where-Object HasCursor)
    $AnyHeader      = [bool]($AllModels | Where-Object { $_.HeaderParameters.Count })
    $AnyMulti       = [bool]($AllModels | Where-Object { $_.MultiParameters.Count })
    $AnyBody        = [bool]($AllModels | Where-Object { $_.BodyParameter.Count })
    $AnyFile        = [bool]($AllModels | Where-Object IsFile)

    #Region     [ Help ]

    $Required   = @()
    $Optional   = @()

    $Help = [System.Collections.Generic.List[string]]::new()
    $Help.Add('<#')
    $Help.Add('    .SYNOPSIS')
    $Help.Add((Format-HelpBlock -Text (($Members | ForEach-Object { if ($_.Endpoint.Summary) { $_.Endpoint.Summary.TrimEnd('.') } else { "Calls the $($_.Endpoint.Method) method of the $($_.Endpoint.Path) endpoint" } } | Select-Object -Unique) -join ' / ')))
    $Help.Add('')
    $Help.Add('    .DESCRIPTION')

    foreach ($Member in $Members) {

        $Endpoint       = $Member.Endpoint
        $Summary        = if ($Endpoint.Summary) { $Endpoint.Summary } else { "Calls the $($Endpoint.Path) endpoint" }
        $Description    = ConvertTo-HelpText -Text $Endpoint.Operation.description

        $Prefix = if ($Merged) { "Parameter set [ $($Member.SetName) ] - " } else { '' }
        $Help.Add((Format-HelpBlock -Text "${Prefix}The $FunctionName cmdlet invokes the $($Endpoint.Method) method of the $($Endpoint.Path) endpoint ($($Summary.TrimEnd('.')))"))
        $Help.Add('')
        if ($Description) {
            $Help.Add((Format-HelpBlock -Text $Description))
            $Help.Add('')
        }

        if ($Endpoint.Operation.deprecated -eq $true -or $Endpoint.Operation.summary -match 'DEPRECATED') {
            $Help.Add('        This endpoint is deprecated by SentinelOne and may be removed in a future API version')
            $Help.Add('')
        }

        $Required += @($Endpoint.Operation.'x-s1-required-permissions' | Where-Object { $_ })
        $Optional += @($Endpoint.Operation.'x-s1-optional-permissions' | Where-Object { $_ })

    }

    if ($Unit.IsWrite) {
        $Help.Add('        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it')
    }
    else { $Help.RemoveAt($Help.Count - 1) }

    $Documented = @{}
    foreach ($Member in $Members) {
        foreach ($Parameter in $Member.Model.OrderedParameters) {

            if ($Documented.ContainsKey($Parameter.Name)) { continue }
            $Documented[$Parameter.Name] = $true

            $Help.Add('')
            $Help.Add("    .PARAMETER $($Parameter.Name)")
            $Help.Add((Format-HelpBlock -Text $Parameter.Description))

            if ($Parameter.Enum.Count -gt 0 -and $Parameter.Enum.Count -le 25) {
                $Help.Add('')
                $Help.Add('        Allowed values:')
                $Help.Add("        $(($Parameter.Enum | ForEach-Object { "'$_'" }) -join ', ')")
            }
            elseif ($Parameter.Enum.Count -gt 25) {
                $Help.Add('')
                $Help.Add("        Allowed values: $($Parameter.Enum.Count) values are accepted, use tab completion to view them")
            }

            if ($Parameter.PsType -like '*[[]]') {
                $Help.Add('')
                $Help.Add('        Accepts multiple values which are sent to the API as a comma separated list')
            }

        }
    }

    if ($AnyCursor) {
        $Help.Add('')
        $Help.Add('    .PARAMETER AllResults')
        $Help.Add('        Returns all items from the endpoint by following the pagination cursor')
        $Help.Add('')
        $Help.Add('        When using this parameter there is no need to use the cursor parameter')
    }

    if ($AnyFile) {
        $Help.Add('')
        $Help.Add('    .PARAMETER OutFile')
        $Help.Add('        Saves the downloaded file to the defined path & returns the file object')
        $Help.Add('')
        $Help.Add('        When not defined the file is returned as a byte array (or as text for a text file)')
    }

    $Help.Add('')
    $Help.Add('    .PARAMETER Raw')
    $Help.Add('        Returns the full API response (data, pagination, & errors) instead of only the data')

    foreach ($Member in $Members) {

        $Endpoint   = $Member.Endpoint
        $Model      = $Member.Model

        $MandatorySplat = ($Model.OrderedParameters | Where-Object Mandatory | ForEach-Object {
            if ($_.Name -eq 'Data') { '-Data @{ data = @{} }' } else { "-$($_.Name) $(Get-SampleValue -Parameter $_)" }
        }) -join ' '

        $BaseCommand = (@($FunctionName, $MandatorySplat) | Where-Object { $_ }) -join ' '

        $Help.Add('')
        $Help.Add('    .EXAMPLE')
        $Help.Add("        $BaseCommand$(if ($Endpoint.IsWrite) { ' -WhatIf' })")
        $Help.Add('')

        if ($Endpoint.IsWrite) { $Help.Add("        Shows the $($Endpoint.Method) request to the $($Endpoint.Path) endpoint without sending it") }
        else                   { $Help.Add("        Returns the result of the $($Endpoint.Path) endpoint") }

        $Scoped = @($Model.QueryParameters | Where-Object { $_.Name -in 'siteIds','accountIds' -and -not $_.Mandatory } | Select-Object -First 1)
        $ExtraParts = @()
        if (-not $Endpoint.IsWrite) {
            if ($Scoped) { $ExtraParts += "-$($Scoped[0].Name) '1234567890'" }
            if ($Model.LimitParameter) { $ExtraParts += "-$($Model.LimitParameter.Name) 10" }
        }
        if ($ExtraParts) {
            $Help.Add('')
            $Help.Add('    .EXAMPLE')
            $Help.Add("        $((@($BaseCommand) + $ExtraParts) -join ' ')")
            $Help.Add('')
            $Help.Add("        Returns the result of the $($Endpoint.Path) endpoint limited to the defined $(if ($Scoped) { "$($Scoped[0].Name) scope" } else { 'number of items' })")
        }

        if ($Model.IsFile) {
            $Help.Add('')
            $Help.Add('    .EXAMPLE')
            $Help.Add("        $BaseCommand -OutFile '.\download.zip'")
            $Help.Add('')
            $Help.Add("        Saves the file of the $($Endpoint.Path) endpoint to the defined path")
        }

        if ($Model.HasCursor) {
            $Help.Add('')
            $Help.Add('    .EXAMPLE')
            $Help.Add("        $BaseCommand -AllResults")
            $Help.Add('')
            $Help.Add("        Returns every item from the $($Endpoint.Path) endpoint by following the pagination cursor")
        }

    }

    $Help.Add('')
    $Help.Add('    .NOTES')

    foreach ($Member in $Members) {

        $Endpoint = $Member.Endpoint
        $Help.Add("        Endpoint : $($Endpoint.Method) $($Endpoint.Path)")
        if ($Endpoint.FormData) { $Help.Add('        The multipart/form-data body of this endpoint is not supported by this function') }

    }

    $Required = @($Required | Select-Object -Unique)
    $Optional = @($Optional | Select-Object -Unique)
    $Help.Add("        Required permissions : $(if ($Required.Count) { $Required -join ', ' } else { 'N/A' })")
    if ($Optional.Count) { $Help.Add("        Optional permissions : $($Optional -join ', ')") }
    if ($Members | Where-Object { $_.Endpoint.Path -match $SensitivePattern }) {
        $Help.Add('')
        $Help.Add('        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly')
    }
    $Help.Add('')
    $Help.Add('    .LINK')
    $Help.Add("        $GitHubPageUri/site/$($Unit.Category)/$FunctionName.html")
    $Help.Add('#>')

    #EndRegion  [ Help ]

    #Region     [ Code ]

    $Aliases = @(@($FunctionName -replace '-SentinelOne', '-S1') + @($Unit.OldNames) + @($Unit.OldNames | ForEach-Object { $_ -replace '-SentinelOne', '-S1' }))
    $Aliases = @($Aliases | Select-Object -Unique)
    $Unit | Add-Member -NotePropertyName Aliases -NotePropertyValue $Aliases -Force

    $Binding = @()
    if ($Merged) { $Binding += "DefaultParameterSetName = 'List'" }
    if ($Unit.IsWrite) { $Binding += 'SupportsShouldProcess = $true'; $Binding += "ConfirmImpact = 'High'" }

    $Code = [System.Collections.Generic.List[string]]::new()
    $Code.Add("function $FunctionName {")
    foreach ($Line in $Help) { $Code.Add($Line) }
    $Code.Add('')
    $Code.Add("    [CmdletBinding($($Binding -join ', '))]")
    $Code.Add("    [Alias($(($Aliases | ForEach-Object { "'$_'" }) -join ', '))]")
    $Code.Add('    param (')

    $ParamLines = [System.Collections.Generic.List[string]]::new()

    # A parameter that is in more than one parameter set is only declared once
    $Declared = [ordered]@{}
    foreach ($Member in $Members) {
        $Position = 0
        foreach ($Parameter in $Member.Model.OrderedParameters) {
            $Key = $Parameter.Name.ToLowerInvariant()
            if (-not $Declared.Contains($Key)) { $Declared[$Key] = [System.Collections.Generic.List[object]]::new() }
            $Declared[$Key].Add([PSCustomObject]@{ Member = $Member; Parameter = $Parameter; Position = $(if ($Parameter.In -eq 'path') { $Position++; $Position - 1 }) })
        }
    }

    # Path parameters are listed first
    foreach ($Entries in ($Declared.Values | Sort-Object -Stable -Property { if ($_ | Where-Object { $_.Parameter.In -eq 'path' }) { 0 } else { 1 } })) {

        $First  = $Entries[0].Parameter
        $Lines  = [System.Collections.Generic.List[string]]::new()

        foreach ($Entry in $Entries) {

            $SetText = if ($Entry.Member.SetName) { ", ParameterSetName = '$($Entry.Member.SetName)'" } else { '' }

            if ($Entry.Parameter.In -eq 'path') {
                $Lines.Add("        [Parameter(Mandatory = `$true, Position = $($Entry.Position), ValueFromPipelineByPropertyName = `$true$SetText)]")
            }
            else {
                $Lines.Add("        [Parameter(Mandatory = `$$($Entry.Parameter.Mandatory.ToString().ToLower())$SetText)]")
            }

        }

        $PathEntry = $Entries | Where-Object { $_.Parameter.In -eq 'path' } | Select-Object -First 1
        if ($PathEntry) {

            $PathParameter      = $PathEntry.Parameter
            $ParameterAliases   = [System.Collections.Generic.List[string]]::new()
            if ($PathEntry.Member.Model.PathParameters.Count -eq 1 -and $PathParameter.ApiName -match '(?i)id$' -and $PathParameter.Name -ine 'id' -and -not ($AllNames | Where-Object { $_ -ieq 'id' })) { $ParameterAliases.Add("'id'") }
            if ($PathParameter.Name -ine $PathParameter.ApiName) { $ParameterAliases.Add("'$($PathParameter.ApiName)'") }
            if ($ParameterAliases.Count) { $Lines.Add("        [Alias($($ParameterAliases -join ', '))]") }

            $Lines.Add('        [ValidateNotNullOrEmpty()]')

        }
        elseif ($Entries | Where-Object { $_.Parameter.Mandatory -and $_.Parameter.PsType -in '[string]', '[string[]]' }) { $Lines.Add('        [ValidateNotNullOrEmpty()]') }

        if ($First.LegacyName -and $First.LegacyName -ine $First.Name) { $Lines.Add("        [Alias('$($First.LegacyName)')]") }
        if ($First.Enum.Count -gt 0) { $Lines.Add("        [ValidateSet($(($First.Enum | ForEach-Object { "'" + ($_ -replace "'", "''") + "'" }) -join ', '))]") }
        if ($First.Range) { $Lines.Add("        [ValidateRange($($First.Range[0]), $($First.Range[1]))]") }

        $Lines.Add("        $($First.PsType)`$$($First.Name)")
        $ParamLines.Add(($Lines -join "`n"))

    }

    if ($AnyFile) {
        $FileLines = foreach ($FileMember in ($Members | Where-Object { $_.Model.IsFile })) {
            $SetText = if ($FileMember.SetName) { ", ParameterSetName = '$($FileMember.SetName)'" } else { '' }
            "        [Parameter(Mandatory = `$false$SetText)]"
        }
        $ParamLines.Add((@($FileLines) + '        [ValidateNotNullOrEmpty()]' + '        [string]$OutFile') -join "`n")
    }

    if ($AnyCursor) {
        $CursorSet = ($Members | Where-Object { $_.Model.HasCursor } | Select-Object -First 1).SetName
        $CursorSetText = if ($CursorSet) { ", ParameterSetName = '$CursorSet'" } else { '' }
        $ParamLines.Add("        [Parameter(Mandatory = `$false$CursorSetText)]`n        [switch]`$AllResults")
    }
    $ParamLines.Add("        [Parameter(Mandatory = `$false)]`n        [switch]`$Raw")

    $Code.Add(($ParamLines -join ",`n`n"))
    $Code.Add('    )')
    $Code.Add('')
    $Code.Add('    begin {')
    $Code.Add('')
    $Code.Add('        $FunctionName   = $MyInvocation.InvocationName')
    $Code.Add('        $ParameterName  = $FunctionName + ''_Parameters'' -replace ''-'',''_''')
    $Code.Add('')
    $Code.Add('    }')
    $Code.Add('')
    $Code.Add('    process {')
    $Code.Add('')
    $Code.Add('        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"')
    $Code.Add('')

    if ($AnyHeader) { $Code.Add('        $RequestHeaders = @{}') }
    if ($AnyMulti)  { $Code.Add('        $MultiValue = @()') }
    if ($AnyBody)   { $Code.Add('        $HasData = $false'); $Code.Add('        $RequestData = $null') }
    if ($AnyHeader -or $AnyMulti -or $AnyBody) { $Code.Add('') }

    if ($Merged) {

        $Code.Add('        switch ($PSCmdlet.ParameterSetName) {')
        foreach ($Member in ($Members | Sort-Object { $_.SetName -ne 'ById' })) {
            $Label = if ($Member.SetName -eq 'List') { 'default' } else { "'$($Member.SetName)'" }
            $Code.Add("            $Label {")
            foreach ($Line in (Get-MemberCode -Member $Member -Pad '                ')) { $Code.Add($Line) }
            $Code.Add('            }')
        }
        $Code.Add('        }')

    }
    else {
        foreach ($Line in (Get-MemberCode -Member $Members[0] -Pad '        ')) { $Code.Add($Line) }
    }

    $Code.Add('')
    $Code.Add('        $InvokeParams = @{')
    $Code.Add("            Method      = '$($Unit.Method)'")
    $Code.Add('            ResourceURI = $ResourceUri')
    $Code.Add('            UriFilter   = $UriParameters')
    if ($AnyCursor) { $Code.Add('            AllResults  = $AllResults') }
    $Code.Add('            Raw         = $Raw')
    if ($Unit.Destructive) { $Code.Add('            Destructive = $true') }
    $Code.Add('        }')
    if ($AnyMulti)  { $Code.Add('        if ($MultiValue.Count) { $InvokeParams.MultiValueParameter = $MultiValue }') }
    if ($AnyHeader) { $Code.Add('        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }') }
    if ($AnyBody)   { $Code.Add('        if ($HasData) { $InvokeParams.Data = $RequestData }') }
    if ($AnyFile)   { $Code.Add('        if ($OutFile) { $InvokeParams.OutFile = $OutFile }') }

    $Code.Add('')
    $Code.Add('        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false')
    $Code.Add('')

    if ($Unit.IsWrite) {
        $Code.Add("        if (`$PSCmdlet.ShouldProcess(`$ResourceUri, `"`$FunctionName ($($Unit.Method))`")) {")
        $Code.Add('            return Invoke-SentinelOneRequest @InvokeParams')
        $Code.Add('        }')
    }
    else {
        $Code.Add('        return Invoke-SentinelOneRequest @InvokeParams')
    }

    $Code.Add('')
    $Code.Add('    }')
    $Code.Add('')
    $Code.Add('    end {}')
    $Code.Add('')
    $Code.Add('}')

    #EndRegion  [ Code ]

    $FolderPath = Join-Path -Path $PublicPath -ChildPath $Unit.Category
    $FilePath   = Join-Path -Path $FolderPath -ChildPath "$FunctionName.ps1"

    if ($PSCmdlet.ShouldProcess($FilePath, 'Create public function')) {
        if (-not (Test-Path -Path $FolderPath)) { New-Item -Path $FolderPath -ItemType Directory > $null }
        [System.IO.File]::WriteAllText($FilePath, (($Code -join "`n") + "`n"), $Utf8NoBom)
    }

    $GeneratedFiles.Add($FilePath)

}

# Nothing is deleted. Files that are no longer generated (such as functions of an older spec) are moved to the archive folder
# because ModuleBuilder would add every file in the Public folder to the built module
$GeneratedSet = [System.Collections.Generic.HashSet[string]]::new([string[]]@($GeneratedFiles), [System.StringComparer]::OrdinalIgnoreCase)
$StaleFiles   = @(Get-ChildItem -Path $PublicPath -Recurse -File -ErrorAction SilentlyContinue | Where-Object { -not $GeneratedSet.Contains($_.FullName) })

foreach ($StaleFile in $StaleFiles) {

    $ArchiveFile = Join-Path -Path $ArchivePath -ChildPath $StaleFile.FullName.Substring($ModulePath.Length + 1)

    if ($PSCmdlet.ShouldProcess($StaleFile.FullName, "Move to [ $ArchiveFile ]")) {
        New-Item -Path (Split-Path -Path $ArchiveFile -Parent) -ItemType Directory -Force > $null
        Move-Item -Path $StaleFile.FullName -Destination $ArchiveFile -Force
    }

}

if ($StaleFiles.Count) { Write-Verbose " -       - Moved [ $($StaleFiles.Count) ] files that are no longer generated to [ $ArchivePath ]" }

#EndRegion  [ Generate Functions ]

#Region     [ Manifest & CSV ]

Write-Verbose " - (5/5) - $(Get-Date -Format MM-dd-HH:mm) - Updating module manifest & endpoints.csv"

$ModuleFileEntries = @(
    foreach ($File in $PrivateFiles) { 'Private/' + (($File.FullName.Substring($ModulePath.Length + 1)) -replace '^Private[\\/]', '' -replace '\\', '/') }
    foreach ($File in (Sort-Ordinal -Items @($GeneratedFiles) -Key { $_ -replace '\\', '/' })) { 'Public/' + (($File.Substring($PublicPath.Length + 1)) -replace '\\', '/') }
)

$NestedModules      = ($ModuleFileEntries | ForEach-Object { "                    '$_'" }) -join ",`n"
$ExportedFunctions  = (@(Sort-Ordinal -Items @((@($PrivateFunctions.Name) + @($Units.Function) | Select-Object -Unique))) | ForEach-Object { "        '$_'" }) -join ",`n"

$PrivateAliases = foreach ($File in $PrivateFiles) {
    $Ast = [System.Management.Automation.Language.Parser]::ParseFile($File.FullName, [ref]$null, [ref]$null)
    $Defined = $Ast.EndBlock.Statements | Where-Object { $_ -is [System.Management.Automation.Language.FunctionDefinitionAst] }
    foreach ($Function in $Defined) {
        foreach ($Attribute in $Function.Body.ParamBlock.Attributes | Where-Object { $_.TypeName.Name -eq 'Alias' }) {
            foreach ($Argument in $Attribute.PositionalArguments) { $Argument.Value }
        }
    }
}

# Every function gets a short alias, Get-SentinelOneAccounts -> Get-S1Accounts. Combined functions also keep their original names as aliases
$AllAliases         = @(@($PrivateAliases) + @($Units.Aliases) | Select-Object -Unique)
$ExportedAliases    = (@(Sort-Ordinal -Items $AllAliases) | ForEach-Object { "        '$_'" }) -join ",`n"

if ($PSCmdlet.ShouldProcess($ManifestPath, 'Update NestedModules, FunctionsToExport, & AliasesToExport')) {

    $Manifest = [System.IO.File]::ReadAllText($ManifestPath)

    $Manifest = [regex]::Replace($Manifest, '(?s)    NestedModules = .*?(?=\r?\n\r?\n    # Functions to export)', "    NestedModules = @(`n$NestedModules`n    )")
    $Manifest = [regex]::Replace($Manifest, '(?s)    FunctionsToExport = .*?(?=\r?\n\r?\n    # Cmdlets to export)', "    FunctionsToExport = @(`n$ExportedFunctions`n    )")
    $Manifest = [regex]::Replace($Manifest, '(?s)    AliasesToExport = .*?(?=\r?\n\r?\n    # List of all modules)', "    AliasesToExport = @(`n$ExportedAliases`n    )")

    [System.IO.File]::WriteAllText($ManifestPath, $Manifest, $Utf8NoBom)

}

# endpoints.csv
$CsvRows = [System.Collections.Generic.List[object]]::new()

foreach ($Function in (Sort-Ordinal -Items @($PrivateFunctions) -Key { $_.File.FullName -replace '\\', '/' })) {

    $Method = switch -Regex ($Function.Name) {
        '^(Get|Test|Invoke|ConvertTo|Import)-'          { 'GET' }
        '^Remove-'                                      { 'DELETE' }
        default                                         { 'PUT' }
    }

    $CsvRows.Add([PSCustomObject]@{ Category = 'Internal'; EndpointUri = ''; Method = $Method; Function = $Function.Name; Example = 'N/A'; Complete = 'Yes'; Notes = '' })

}

foreach ($Endpoint in (Sort-Ordinal -Items @($Endpoints) -Key { "$($_.Path)|$(@('GET','POST','PUT','PATCH','DELETE').IndexOf($_.Method))" })) {

    $Notes = [System.Collections.Generic.List[string]]::new()

    if ($Endpoint.Path -match $SensitivePattern) { $Notes.Add('Returns sensitive data') }
    if ($Endpoint.SetName) { $Notes.Add("Parameter set $($Endpoint.SetName)") }

    if ($Endpoint.IsWrite) { $Notes.Add('Write') }
    if ($Endpoint.FormData) { $Notes.Add('multipart/form-data body not supported') }
    if ($Endpoint.Model.IsFile) { $Notes.Add('File download') }

    $Example = if ($ExampleMap.ContainsKey($Endpoint.Function)) { $ExampleMap[$Endpoint.Function] } else { '' }

    $CsvRows.Add([PSCustomObject]@{ Category = $Endpoint.Category; EndpointUri = $Endpoint.Path; Method = $Endpoint.Method; Function = $Endpoint.Function; Example = $Example; Complete = 'Yes'; Notes = ($Notes -join '; ') })

}

if ($PSCmdlet.ShouldProcess($CsvPath, 'Update endpoints.csv')) {
    # Written with LF line endings on every platform so that the generated file is identical on Windows, Linux, & macOS
    $CsvText = (@($CsvRows | ConvertTo-Csv -NoTypeInformation -UseQuotes AsNeeded) -join "`n") + "`n"
    [System.IO.File]::WriteAllText($CsvPath, $CsvText, $Utf8NoBom)
}

#EndRegion  [ Manifest & CSV ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)

$MergedCount    = @($Units | Where-Object { $_.Members.Count -gt 1 }).Count
$WriteCount     = @($Units | Where-Object IsWrite).Count

Write-Output "Generated [ $($Units.Count) ] functions ([ $WriteCount ] write, [ $MergedCount ] combined) across [ $(($Units.Category | Select-Object -Unique).Count) ] categories, tracked [ $($Endpoints.Count) ] endpoints"

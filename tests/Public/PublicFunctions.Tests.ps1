<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: PublicFunctions.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for every generated public function

.DESCRIPTION
    Pester tests that verify every endpoint in the endpoints.csv file has a public function
    and that each function calls the expected endpoint with the expected method

    Invoke-SentinelOneRequest is mocked in every test, & Invoke-WebRequest is mocked to throw, so
    no real API calls are ever made

.PARAMETER ModuleName
    The name of the local module to import

.PARAMETER Version
    The version of the local module to import

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.LINK
    https://celerium.org

#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.SentinelOne',

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory=$true)]
    [ValidateSet('built','notBuilt')]
    [string]$BuildTarget
)

BeforeDiscovery {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    $PesterTestName    = (Get-Item -Path $PSCommandPath).Name

    $EndpointData       = Get-TestEndpointData
    $Implemented        = $EndpointData.Implemented

}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget

    Mock Invoke-SentinelOneRequest -ModuleName $ModuleName { }
    Mock Invoke-WebRequest -ModuleName $ModuleName { throw 'Unexpected un-mocked request' }

    $ModulePath         = Get-TestModulePath -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget
    $EndpointData       = Get-TestEndpointData

    $SpecPath           = Get-TestSpecPath
    $Spec               = if ($SpecPath) { [System.IO.File]::ReadAllText($SpecPath) | ConvertFrom-Json } else { $null }

    function Get-TestQueryName {
        # Returns the API names of the query parameters of an endpoint in the swagger spec
        param ([string]$Path, [string]$Method)

        $Operation = $Spec.paths.$Path.($Method.ToLowerInvariant())
        foreach ($Parameter in @($Operation.parameters)) {
            if ($Parameter.in -eq 'query') { $Parameter.name }
        }
    }

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the [ $BuildTarget ] public functions of [ $ModuleName ] with [ $PesterTestName ]" -Tag @('public') {

    Context "[ endpoints.csv ] tracking" {

        It "Has a function for every endpoint" {
            $EndpointData.NotImplemented.Count | Should -Be 0
            $EndpointData.Implemented.Count | Should -BeGreaterThan 800
        }

        It "Tracks every HTTP method" {
            $EndpointData.Implemented.HttpMethod | Select-Object -Unique | Should -Contain 'GET'
            $EndpointData.Implemented.HttpMethod | Select-Object -Unique | Should -Contain 'POST'
            $EndpointData.Implemented.HttpMethod | Select-Object -Unique | Should -Contain 'PUT'
            $EndpointData.Implemented.HttpMethod | Select-Object -Unique | Should -Contain 'DELETE'
        }

        It "Combines a list endpoint & its single item endpoint into one function" {
            $Combined = $EndpointData.Implemented | Group-Object { $_.FunctionName } | Where-Object { $_.Count -gt 1 }
            $Combined.Count | Should -BeGreaterThan 5
            $Combined.Name | Should -Contain 'Get-SentinelOneAccounts'
        }

        It "Exports a function for every tracked function" {
            $Exported = (Get-Module -Name $ModuleName).ExportedFunctions.Keys
            foreach ($Function in ($EndpointData.Implemented.FunctionName | Select-Object -Unique)) { $Exported | Should -Contain $Function }
        }

        It "Tracks every other exported function as Internal" {
            $Tracked = $EndpointData.Implemented.FunctionName
            $Other = (Get-Module -Name $ModuleName).ExportedFunctions.Keys | Where-Object { $_ -notin $Tracked }
            foreach ($Function in $Other) { $EndpointData.Internal.Function | Should -Contain $Function }
        }

        It "Marks the write endpoints" {
            @($EndpointData.Implemented | Where-Object { $_.IsWrite }).Count | Should -BeGreaterThan 400
        }

        It "Tracks every endpoint of the spec" {
            if (-not $Spec) { Set-ItResult -Skipped -Because 'the spec was not found in the docs folder'; return }

            $Expected = foreach ($Path in $Spec.paths.PSObject.Properties) { foreach ($Method in $Path.Value.PSObject.Properties.Name) { if ($Method -in 'get', 'post', 'put', 'patch', 'delete', 'head') { "$($Method.ToUpper()) $($Path.Name)" } } }
            $Tracked  = $EndpointData.Rows | Where-Object { $_.Category -ne 'Internal' } | ForEach-Object { "$($_.Method) $($_.EndpointUri)" }
            @($Expected | Sort-Object) | Should -Be @($Tracked | Sort-Object)
        }

        It "Marks the endpoints that download a file" {
            @($EndpointData.Implemented | Where-Object { $_.IsFile }).FunctionName | Sort-Object | Should -Be @('Get-SentinelOneAgentsUploadsById', 'Get-SentinelOneUpdateAgentDownloadById', 'Get-SentinelOneUpdateAgentDownloadBySiteIdById')
        }

        It "Treats the GET endpoint that deletes data as a write function" {
            $Row = $EndpointData.Rows | Where-Object { $_.EndpointUri -like '*/offboarding' }
            $Row.Method | Should -Be 'GET'
            $Row.Function | Should -BeLike 'Remove-*'
            $Row.Notes | Should -BeLike 'Write*'
        }

        It "Uses Get- for GET, Set- for POST\PUT\PATCH, & Remove- for DELETE" {
            $Bad = $EndpointData.Rows | Where-Object { $_.Category -ne 'Internal' -and $_.Function -and -not (
                ($_.Method -eq 'GET' -and $_.Function -like 'Get-*') -or
                ($_.Method -in 'POST', 'PUT', 'PATCH' -and $_.Function -like 'Set-*') -or
                ($_.Method -eq 'DELETE' -and $_.Function -like 'Remove-*') -or
                ($_.Method -eq 'GET' -and $_.Notes -like 'Write*' -and $_.Function -like 'Remove-*')
            ) }
            $Bad | Should -BeNullOrEmpty
        }

    }

    Context "[ <functionName> ] <httpMethod> <endpointUri>" -ForEach $Implemented {

        It "[ <functionName> ] is exported by the module" {
            Get-Command -Name $FunctionName -Module $ModuleName -ErrorAction SilentlyContinue | Should -Not -BeNullOrEmpty
        }

        It "[ <functionName> ] calls the endpoint with the expected request" {
            $Command    = Get-Command -Name $FunctionName -Module $ModuleName
            $Parameters = Get-TestParameterSet -Command $Command -ParameterSetName $ParameterSet
            if ($IsWrite) { $Parameters.Confirm = $false }

            & $FunctionName @Parameters > $null

            if ($IsWrite) {
                Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                    $Method -eq $HttpMethod -and $ResourceURI -match $PathPattern -and $ResourceURI -notmatch '[{}]'
                }
            }
            else {
                Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                    $Method -eq 'GET' -and $ResourceURI -match $PathPattern -and $ResourceURI -notmatch '[{}]' -and -not $Destructive
                }
            }
        }

        It "[ <functionName> ] sends every query parameter of the endpoint & nothing else" {
            if (-not $Spec) { Set-ItResult -Skipped -Because 'the spec was not found in the docs folder'; return }

            $Command    = Get-Command -Name $FunctionName -Module $ModuleName
            $Parameters = Get-TestParameterSet -Command $Command -ParameterSetName $ParameterSet -All
            if ($IsWrite) { $Parameters.Confirm = $false }

            # Path, header, & body parameters are not sent in the query string, renamed parameters are sent with their API name
            $ExpectedNames = (@(Get-TestQueryName -Path $EndpointUri -Method $HttpMethod) | Sort-Object -Unique) -join ','

            & $FunctionName @Parameters > $null

            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { (@($UriFilter.Keys) | Sort-Object -Unique) -join ',' -eq $ExpectedNames }
        }

        It "[ <functionName> ] does not send anything with -WhatIf" -Skip:(-not $IsWrite) {
            $Command    = Get-Command -Name $FunctionName -Module $ModuleName
            $Parameters = Get-TestParameterSet -Command $Command -ParameterSetName $ParameterSet

            & $FunctionName @Parameters -WhatIf > $null

            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 0 -Exactly
        }

    }

    Context "[ $ModuleName ] behavior" {

        It "Passes -Raw to the request" {
            Get-SentinelOneAccounts -Raw > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Raw -eq $true }
        }

        It "Passes -AllResults to the request" {
            Get-SentinelOneAgents -AllResults > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $AllResults -eq $true -and $UriFilter['limit'] -eq 1000 }
        }

        It "Keeps a user defined limit with -AllResults" {
            Get-SentinelOneAgents -AllResults -Limit 50 > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $UriFilter['limit'] -eq 50 }
        }

        It "Lists with a combined function when no id is used" {
            Get-SentinelOneAccounts > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/web/api/v2.1/accounts' }
        }

        It "Gets a single item with a combined function when the id is used" {
            Get-SentinelOneAccounts -AccountId '123' > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/web/api/v2.1/accounts/123' }
        }

        It "Keeps the original single item function names as aliases" {
            (Get-Alias -Name Get-SentinelOneAccountsById).ResolvedCommandName | Should -Be 'Get-SentinelOneAccounts'
            (Get-Alias -Name Get-S1AccountsById).ResolvedCommandName | Should -Be 'Get-SentinelOneAccounts'
            Get-SentinelOneAccountsById -AccountId '123' > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/web/api/v2.1/accounts/123' }
        }

        It "Does not allow the list & single item parameters to be mixed" {
            { Get-SentinelOneAccounts -AccountId '123' -AllResults } | Should -Throw
        }

        It "Escapes path parameters" {
            Get-SentinelOneAccounts -AccountId 'a/b c' > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/web/api/v2.1/accounts/a%2Fb%20c' }
        }

        It "Accepts the path parameter from the pipeline by property name" {
            [PSCustomObject]@{ id = '123' } | Get-SentinelOneSites > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $ResourceURI -eq '/web/api/v2.1/sites/123' }
        }

        It "Sends typed dates in the query string as dates" {
            $Date = [datetime]::new(2025, 1, 2, 3, 4, 5, [System.DateTimeKind]::Utc)
            Get-SentinelOneApplicationManagementRisksCves -PublishedDateGt $Date > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $UriFilter['publishedDate__gt'] -is [datetime] }
        }

        It "Accepts the old underscore parameter name as an alias" {
            $Date = [datetime]::new(2025, 1, 2, 3, 4, 5, [System.DateTimeKind]::Utc)
            Get-SentinelOneApplicationManagementRisksCves -publishedDate__gt $Date > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $UriFilter['publishedDate__gt'] -is [datetime] }
        }

        It "Maps a renamed query parameter back to the API name" {
            Get-SentinelOneLogCollectionRulesByAgentType -AgentType 'windows' -AgentTypeFilter 'linux' > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $ResourceURI -eq '/web/api/v2.1/log-collection/rules/windows' -and $UriFilter.Keys -contains 'agentType' -and $UriFilter.Keys -notcontains 'agentTypeFilter'
            }
        }

        It "Sends header parameters as headers" {
            Get-SentinelOneSdlQueriesById -id 'abc' -XDatasetQueryForwardTag 'tag' -LastStepSeen 1 > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Headers['X-Dataset-Query-Forward-Tag'] -eq 'tag' }
        }

        It "Passes -OutFile to the request of a file download function" {
            Get-SentinelOneUpdateAgentDownloadById -PackageId '123' -OutFile 'agent.msi' > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $ResourceURI -eq '/web/api/v2.1/update/agent/download/123' -and $OutFile -eq 'agent.msi' -and $UriFilter.Count -eq 0
            }
        }

        It "Only has -OutFile on the file download functions" {
            (Get-Command -Name Get-SentinelOneAgentsUploadsById).Parameters.Keys | Should -Contain 'OutFile'
            (Get-Command -Name Get-SentinelOneAgents).Parameters.Keys | Should -Not -Contain 'OutFile'
        }

        It "Sends a write body to the request" {
            Set-SentinelOneAgentsActionsDisconnect -Data @{ filter = @{ siteIds = '123' } } -Confirm:$false > $null
            Should -Invoke Invoke-SentinelOneRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Method -eq 'POST' -and $Data.filter.siteIds -eq '123'
            }
        }

    }

    Context "[ $ModuleName ] write function wiring" {

        BeforeAll {
            $WriteNames     = @($EndpointData.Implemented | Where-Object { $_.IsWrite } | ForEach-Object { $_.FunctionName } | Select-Object -Unique)
            $ReadNames      = @($EndpointData.Implemented | Where-Object { -not $_.IsWrite } | ForEach-Object { $_.FunctionName } | Select-Object -Unique)
        }

        It "Every write function asks for confirmation (SupportsShouldProcess & ConfirmImpact High)" {
            $Bad = foreach ($Name in $WriteNames) {
                $Binding = (Get-Command -Name $Name -Module $ModuleName).ScriptBlock.Attributes | Where-Object { $_ -is [System.Management.Automation.CmdletBindingAttribute] }
                if (-not $Binding.SupportsShouldProcess -or $Binding.ConfirmImpact -ne 'High') { $Name }
            }
            $Bad | Should -BeNullOrEmpty
        }

        It "Every write function uses ShouldProcess before it sends a request" {
            $Bad = foreach ($Name in $WriteNames) {
                $Definition = (Get-Command -Name $Name -Module $ModuleName).Definition
                $Should = $Definition.IndexOf('$PSCmdlet.ShouldProcess(')
                $Send   = $Definition.IndexOf('Invoke-SentinelOneRequest @InvokeParams')
                if ($Should -lt 0 -or $Send -lt $Should) { $Name }
            }
            $Bad | Should -BeNullOrEmpty
        }

        It "Every read function only sends GET requests" {
            $Bad = foreach ($Name in $ReadNames) {
                $Definition = (Get-Command -Name $Name -Module $ModuleName).Definition
                if ($Definition -notmatch "Method\s*=\s*'GET'" -or $Definition -match "Destructive|ShouldProcess") { $Name }
            }
            $Bad | Should -BeNullOrEmpty
        }

        It "Every public function has a -Raw parameter" {
            $Bad = foreach ($Name in @($WriteNames + $ReadNames)) { if ((Get-Command -Name $Name -Module $ModuleName).Parameters.Keys -notcontains 'Raw') { $Name } }
            $Bad | Should -BeNullOrEmpty
        }

        It "Every alias points to an exported function" {
            $Module = Get-Module -Name $ModuleName
            foreach ($Name in $Module.ExportedAliases.Keys) { $Module.ExportedFunctions.Keys | Should -Contain $Module.ExportedAliases[$Name].ReferencedCommand.Name }
        }

        It "Every function has a short [ S1 ] alias" {
            $Aliases = (Get-Module -Name $ModuleName).ExportedAliases
            foreach ($Name in (Get-Module -Name $ModuleName).ExportedFunctions.Keys) { $Aliases.Keys | Should -Contain ($Name -replace '-SentinelOne', '-S1') }
        }

    }

}

Describe "Testing that nothing in the repository sends a write request automatically with [ $PesterTestName ]" -Tag @('public', 'writeSafety') {

    BeforeAll {

        $WriteFunctions = @($EndpointData.Implemented | Where-Object { $_.IsWrite } | ForEach-Object { $_.FunctionName } | Select-Object -Unique)
        $WriteFunctions += @($WriteFunctions | ForEach-Object { $_ -replace '-SentinelOne', '-S1' })

        $RootPath   = Get-TestRootPath
        $Scripts    = @(Get-ChildItem -Path (Join-Path -Path $RootPath -ChildPath 'examples') -Filter '*.ps1' -File -Recurse) + @(Get-ChildItem -Path (Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'tests') -ChildPath 'Live') -Filter '*.ps1' -File)

        $ModuleFiles = @(Get-ChildItem -Path $ModulePath -Include '*.ps1', '*.psm1' -Recurse)

    }

    It "The example scripts & the live tests do not call a write function" {
        $Scripts.Count | Should -BeGreaterThan 2
        $Calls = foreach ($Script in $Scripts) {
            $Ast = [System.Management.Automation.Language.Parser]::ParseFile($Script.FullName, [ref]$null, [ref]$null)
            $Ast.FindAll({ param($Node) $Node -is [System.Management.Automation.Language.CommandAst] }, $true) | ForEach-Object { $_.GetCommandName() } | Where-Object { $_ -in $WriteFunctions }
        }
        $Calls | Should -BeNullOrEmpty
    }

    It "Only the request & test functions call the web cmdlets" {
        $Callers = foreach ($File in $ModuleFiles) {
            $Ast = [System.Management.Automation.Language.Parser]::ParseFile($File.FullName, [ref]$null, [ref]$null)
            $Calls = $Ast.FindAll({ param($Node) $Node -is [System.Management.Automation.Language.CommandAst] -and $Node.GetCommandName() -in 'Invoke-WebRequest', 'Invoke-RestMethod', 'Invoke-Expression', 'iex' }, $true)
            if ($Calls) { $File.Name }
        }

        if ($BuildTarget -eq 'built') { $Callers | Should -Be "$ModuleName.psm1" }
        else { $Callers | Sort-Object | Should -Be @('Invoke-SentinelOneRequest.ps1', 'Test-SentinelOneAPIKey.ps1') }
    }

    It "The only function that sends a request that is not a GET request is Invoke-SentinelOneRequest" {
        $Hits = foreach ($File in $ModuleFiles) {
            $Ast = [System.Management.Automation.Language.Parser]::ParseFile($File.FullName, [ref]$null, [ref]$null)
            $Hashtables = $Ast.FindAll({ param($Node) $Node -is [System.Management.Automation.Language.HashtableAst] }, $true)
            foreach ($Hashtable in $Hashtables) {
                foreach ($Pair in $Hashtable.KeyValuePairs) {
                    if ($Pair.Item1.Extent.Text.Trim('"', "'") -eq 'Method') {
                        $Value = $Pair.Item2.Extent.Text.Trim().Trim('"', "'")
                        if ($Value -notin 'GET', 'POST', 'PUT', 'PATCH', 'DELETE', '$Method') { "$($File.Name)=$Value" }
                    }
                }
            }
        }
        $Hits | Should -BeNullOrEmpty
    }

}

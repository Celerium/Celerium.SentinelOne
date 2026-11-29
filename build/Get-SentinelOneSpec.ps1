<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Get-SentinelOneSpec.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-11-21
        EMAIL:   celerium@Celerium.org

    TODO:

.SYNOPSIS
    Downloads the latest SentinelOne swagger (OpenAPI 2.0) spec to the docs folder

.DESCRIPTION
    The Get-SentinelOneSpec.ps1 script downloads the swagger spec of the SentinelOne Management
    Console REST API (https://<your-console>.sentinelone.net/apidoc/swagger_2_1.json) and saves it
    to the docs folder with the following naming convention:

        {product}-{version}.json

    The product is SentinelOne & the version is the info.version value of the spec with a leading v,
    such as SentinelOne-v2.1.json

    SentinelOne hosts the spec on every management console & the console requires an API token to
    download it. The API token is read from the SENTINELONE_API_KEY environment variable or from the
    API token defined by Add-SentinelOneAPIKey (when the module is imported). The token is only sent
    in the Authorization header & is never written to a file

    The script never overwrites a different file without keeping it. When a file with the same
    name already exists & is different, the existing file is copied to build\Archive\<date> first.
    When the existing file is identical nothing is changed

    The New-PublicFunctions.ps1 & Compare-SentinelOneSpec.ps1 scripts use the newest spec (highest
    version) in the docs folder, so after a download run New-PublicFunctions.ps1 to regenerate the
    functions

.PARAMETER Uri
    Url of the online swagger spec

    By default the SENTINELONE_BASE_URI environment variable (or the base URI defined by
    Add-SentinelOneBaseURI) is used: <base uri>/apidoc/swagger_2_1.json

.PARAMETER ReferencePath
    Uses a local spec file instead of downloading one, helpful for testing or offline use

.PARAMETER Product
    The product name used in the file name

    Default value: SentinelOne

.PARAMETER OutputPath
    The folder to save the spec in

    Default value: the docs folder of the repository

.EXAMPLE
    $env:SENTINELONE_BASE_URI = 'https://your-console.sentinelone.net'
    $env:SENTINELONE_API_KEY  = 'your-api-token'
    .\Get-SentinelOneSpec.ps1

    Downloads the spec of the console & saves it as docs\SentinelOne-v<version>.json

.EXAMPLE
    .\Get-SentinelOneSpec.ps1 -ReferencePath .\swagger_2_1.json -Verbose

    Saves a local copy of the spec & shows the progress

.EXAMPLE
    .\Get-SentinelOneSpec.ps1 -WhatIf

    Shows what would be saved without writing any files

.INPUTS
    N/A

.OUTPUTS
    PSCustomObject

.LINK
    https://celerium.org

#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 5.1

#Region     [ Parameters ]

[CmdletBinding(DefaultParameterSetName = 'Online', SupportsShouldProcess = $true)]
    param (
        [Parameter(Mandatory = $false, ParameterSetName = 'Online')]
        [ValidateNotNullOrEmpty()]
        [string]$Uri,

        [Parameter(Mandatory = $true, ParameterSetName = 'File')]
        [ValidateNotNullOrEmpty()]
        [string]$ReferencePath,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$Product = 'SentinelOne',

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$OutputPath
    )

#EndRegion  [ Parameters ]

Write-Verbose ''
Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$StartDate = Get-Date

#Region     [ Prerequisites ]

$RootPath = Split-Path -Path $PSScriptRoot -Parent
if (-not $OutputPath) { $OutputPath = Join-Path -Path $RootPath -ChildPath 'docs' }

if ($PSCmdlet.ParameterSetName -eq 'Online' -and -not $Uri) {

    $BaseUri = if ($env:SENTINELONE_BASE_URI) { $env:SENTINELONE_BASE_URI }
               else { Get-Variable -Name 'SentinelOneModuleBaseUri' -Scope Global -ValueOnly -ErrorAction SilentlyContinue }

    if (-not $BaseUri) { throw 'The spec is hosted on your management console, use -Uri or set the SENTINELONE_BASE_URI environment variable' }

    $Uri = ([System.Uri]$BaseUri).GetLeftPart([System.UriPartial]::Authority) + '/apidoc/swagger_2_1.json'

}

$Utf8NoBom = [System.Text.UTF8Encoding]::new($false)

#EndRegion  [ Prerequisites ]

#Region     [ Helper Functions ]

function Get-SpecApiToken {
    # The API token is read from the environment variable or from the module, it is never written anywhere
    if ($env:SENTINELONE_API_KEY) { return $env:SENTINELONE_API_KEY }

    if (Get-Command -Name 'Get-SentinelOneAPIKey' -ErrorAction SilentlyContinue) {
        return (Get-SentinelOneAPIKey -AsPlainText -WarningAction SilentlyContinue)
    }

    return $null
}

function Test-SpecJson {
    # Returns the spec text when it is valid JSON
    param ([string]$Text, [string]$Source)

    $Text = $Text.TrimStart([char]0xFEFF)

    if ($Text.TrimStart() -notmatch '^[\{\[]') { throw "The spec from [ $Source ] is not JSON" }

    try { $null = $Text | ConvertFrom-Json -ErrorAction Stop }
    catch { throw "The spec from [ $Source ] is not valid JSON - $($_.Exception.Message)" }

    return $Text
}

#EndRegion  [ Helper Functions ]

#Region     [ Download ]

Write-Verbose " - (1/3) - $(Get-Date -Format MM-dd-HH:mm) - Getting the spec"

if ($PSCmdlet.ParameterSetName -eq 'File') {

    if (-not (Test-Path -Path $ReferencePath -PathType Leaf)) { throw "The reference spec was not found at [ $ReferencePath ]" }

    $Source = $ReferencePath
    $Text   = [System.IO.File]::ReadAllText((Resolve-Path -Path $ReferencePath).ProviderPath, [System.Text.Encoding]::UTF8)

}
else {

    $Source = $Uri

    # Windows PowerShell does not always negotiate TLS 1.2 by default
    if ($PSEdition -eq 'Desktop') {
        [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
    }

    $Request = @{ Uri = $Uri; Method = 'GET'; UseBasicParsing = $true; ErrorAction = 'Stop'; Headers = @{ Accept = 'application/json' } }

    $ApiToken = Get-SpecApiToken
    if ($ApiToken) { $Request.Headers['Authorization'] = "ApiToken $ApiToken" }
    else { Write-Warning 'No API token was found (SENTINELONE_API_KEY or Add-SentinelOneAPIKey), the console normally requires one to download the spec' }
    $ApiToken = $null

    try { $Response = Invoke-WebRequest @Request }
    catch { throw "Unable to download the spec from [ $Uri ] - $($_.Exception.Message)" }

    $Text = [System.Text.Encoding]::UTF8.GetString($Response.RawContentStream.ToArray())

}

#EndRegion  [ Download ]

#Region     [ Validate ]

Write-Verbose " - (2/3) - $(Get-Date -Format MM-dd-HH:mm) - Validating the spec"

$Json   = Test-SpecJson -Text $Text -Source $Source
$Spec   = $Json | ConvertFrom-Json

if (-not $Spec.openapi -and -not $Spec.swagger) { throw "The file from [ $Source ] is not an OpenAPI spec, it does not have an openapi or swagger property" }
if (-not $Spec.paths -or @($Spec.paths.PSObject.Properties).Count -eq 0) { throw "The spec from [ $Source ] does not have any paths" }
if (-not $Spec.info.version) { throw "The spec from [ $Source ] does not have an info.version value" }

# Only characters that are safe in a file name on Windows, Linux, & macOS are kept, the version gets a leading v (SentinelOne-v2.1.json)
$Version    = ("$($Spec.info.version)").Trim() -replace '[^A-Za-z0-9._+-]', '_'
if ($Version -notmatch '^v') { $Version = "v$Version" }
$FileName   = "$Product-$Version.json"
$FilePath   = Join-Path -Path $OutputPath -ChildPath $FileName
$Bytes      = $Utf8NoBom.GetBytes($Json)

#EndRegion  [ Validate ]

#Region     [ Save ]

Write-Verbose " - (3/3) - $(Get-Date -Format MM-dd-HH:mm) - Saving [ $FilePath ]"

$Status      = 'Created'
$ArchiveFile = $null

if (Test-Path -Path $FilePath -PathType Leaf) {

    $Existing = [System.IO.File]::ReadAllBytes($FilePath)

    $Sha        = [System.Security.Cryptography.SHA256]::Create()
    $SameFile   = [System.BitConverter]::ToString($Sha.ComputeHash($Existing)) -eq [System.BitConverter]::ToString($Sha.ComputeHash($Bytes))
    $Sha.Dispose()

    $Status = if ($SameFile) { 'Unchanged' } else { 'Replaced' }

}

if ($Status -eq 'Replaced') {

    # The previous file is kept so that nothing is lost
    $ArchiveFolder  = Join-Path -Path (Join-Path -Path (Join-Path -Path $RootPath -ChildPath 'build') -ChildPath 'Archive') -ChildPath (Get-Date -Format 'yyyyMMdd-HHmmss')
    $ArchiveFile    = Join-Path -Path $ArchiveFolder -ChildPath $FileName

    if ($PSCmdlet.ShouldProcess($FilePath, "Replace with the new spec (the existing file is copied to [ $ArchiveFile ])")) {
        New-Item -Path $ArchiveFolder -ItemType Directory -Force > $null
        Copy-Item -Path $FilePath -Destination $ArchiveFile -Force
        [System.IO.File]::WriteAllBytes($FilePath, $Bytes)
    }
    else { $ArchiveFile = $null }

}
elseif ($Status -eq 'Created') {

    if ($PSCmdlet.ShouldProcess($FilePath, 'Save the spec')) {
        if (-not (Test-Path -Path $OutputPath -PathType Container)) { New-Item -Path $OutputPath -ItemType Directory -Force > $null }
        [System.IO.File]::WriteAllBytes($FilePath, $Bytes)
    }

}

#EndRegion  [ Save ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

$TimeToComplete = New-TimeSpan -Start $StartDate -End (Get-Date)
Write-Verbose 'Time to complete'
Write-Verbose ($TimeToComplete | Select-Object * -ExcludeProperty Ticks,Total*,Milli* | Out-String)

[PSCustomObject]@{
    Status      = $Status
    Path        = $FilePath
    Product     = $Product
    Version     = $Version
    Title       = "$($Spec.info.title)"
    Endpoints   = @($Spec.paths.PSObject.Properties).Count
    Source      = $Source
    ArchivePath = $ArchiveFile
}

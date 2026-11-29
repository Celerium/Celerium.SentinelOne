<#
.SYNOPSIS
    Shows a read-only overview of a single SentinelOne site using the Celerium.SentinelOne module

.DESCRIPTION
    The Invoke-SiteOverviewExample script finds one site by its exact name and then
    gathers a summary of the site using only GET requests that are scoped to that site

    Nothing is created, changed, or deleted

    The script gathers:
        - The site, account, & license details
        - The number of agents
        - The latest threats
        - The groups

.PARAMETER SiteName
    The exact name of the site to summarize

.PARAMETER BaseUri
    Defines the SentinelOne management console url such as https://usea1-partners.sentinelone.net

    If not defined the SENTINELONE_BASE_URI environment variable or a saved module configuration is used

.PARAMETER ApiKey
    Defines the API token to use as a SecureString

    If not defined the SENTINELONE_API_KEY environment variable or a saved module configuration is used

.PARAMETER ThreatsToShow
    Defines how many of the latest threats to show

.EXAMPLE
    .\Invoke-SiteOverviewExample.ps1 -SiteName 'Contoso - HQ'

    Shows an overview of the Contoso - HQ site using the module configuration that is already set

.EXAMPLE
    .\Invoke-SiteOverviewExample.ps1 -SiteName 'Contoso - HQ' -BaseUri 'https://usea1-partners.sentinelone.net' -ApiKey (Read-Host -AsSecureString) -Verbose

    Prompts for the API token & shows progress information while the script runs

.NOTES
    N/A

.INPUTS
    N/A

.OUTPUTS
    Console

.LINK
    https://github.com/Celerium/Celerium.SentinelOne
#>

<############################################################################################
                                        Code
############################################################################################>
#Requires -Version 5.1
<# #Requires -Modules @{ ModuleName='Celerium.SentinelOne'; ModuleVersion='1.0.0' } #>

#Region     [ Parameters ]

    [CmdletBinding()]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$SiteName,

        [Parameter()]
        [string]$BaseUri,

        [Parameter()]
        [securestring]$ApiKey,

        [Parameter()]
        [ValidateRange(1, 100)]
        [int]$ThreatsToShow = 5
    )

#EndRegion  [ Parameters ]

    Write-Verbose ''
    Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
    Write-Verbose ''
    Write-Verbose " - (0/4) - $(Get-Date -Format MM-dd-HH:mm) - Setting up prerequisites"

#Region     [ Prerequisites ]

    Import-Module Celerium.SentinelOne -Verbose:$false

    try {

        if ($BaseUri) { Add-SentinelOneBaseURI -BaseUri $BaseUri }
        if ($ApiKey)  { Add-SentinelOneAPIKey -ApiKeySecureString $ApiKey }

        if ((Test-SentinelOneAPIKey -ErrorAction Stop).StatusCode -ne 200) {
            throw "The SentinelOne base uri or API token are not correct. Run Add-SentinelOneBaseURI & Add-SentinelOneAPIKey to set them"
        }

    }
    catch {
        Write-Error $_
        exit 1
    }

#EndRegion  [ Prerequisites ]

    Write-Verbose " - (1/4) - $(Get-Date -Format MM-dd-HH:mm) - Finding the site"

#Region     [ Find the Site ]

    # The name parameter is an exact match, so only the requested site is returned
    $Site = @((Get-SentinelOneSites -Name $SiteName -Limit 5).sites)

    if ($Site.Count -ne 1) {
        Write-Error "Expected exactly one site named [ $SiteName ] but found [ $($Site.Count) ]"
        exit 1
    }

    $SiteId = $Site[0].id

#EndRegion  [ Find the Site ]

    Write-Verbose " - (2/4) - $(Get-Date -Format MM-dd-HH:mm) - Counting agents"

#Region     [ Agents ]

    $AgentCount = (Get-SentinelOneAgentsCount -SiteIds $SiteId).total

#EndRegion  [ Agents ]

    Write-Verbose " - (3/4) - $(Get-Date -Format MM-dd-HH:mm) - Getting threats & groups"

#Region     [ Threats & Groups ]

    $Threats    = @(Get-SentinelOneThreats -SiteIds $SiteId -Limit $ThreatsToShow -SortBy createdAt -SortOrder desc)
    $Groups     = @(Get-SentinelOneGroups -SiteIds $SiteId -Limit 100 -AllResults)

#EndRegion  [ Threats & Groups ]

    Write-Verbose " - (4/4) - $(Get-Date -Format MM-dd-HH:mm) - Done"

#Region     [ Output ]

    [PSCustomObject]@{
        SiteName        = $Site[0].name
        SiteId          = $SiteId
        AccountName     = $Site[0].accountName
        State           = $Site[0].state
        SiteType        = $Site[0].siteType
        ActiveLicenses  = $Site[0].activeLicenses
        TotalLicenses   = $Site[0].totalLicenses
        Agents          = $AgentCount
        Groups          = $Groups.Count
        LatestThreats   = $Threats | ForEach-Object { [PSCustomObject]@{ Created = $_.threatInfo.createdAt; Name = $_.threatInfo.threatName; Status = $_.threatInfo.mitigationStatus } }
    }

#EndRegion  [ Output ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

<#
.SYNOPSIS
    Exports a read-only agent inventory of a single SentinelOne site using the Celerium.SentinelOne module

.DESCRIPTION
    The Invoke-AgentInventoryExample script finds one site by its exact name and then returns
    an inventory of every agent in that site using only GET requests that are scoped to that site

    Nothing is created, changed, or deleted

.PARAMETER SiteName
    The exact name of the site to inventory

.PARAMETER BaseUri
    Defines the SentinelOne management console url such as https://usea1-partners.sentinelone.net

    If not defined the SENTINELONE_BASE_URI environment variable or a saved module configuration is used

.PARAMETER ApiKey
    Defines the API token to use as a SecureString

    If not defined the SENTINELONE_API_KEY environment variable or a saved module configuration is used

.PARAMETER Path
    Defines where to save the inventory as a CSV file

    If not defined the inventory is only returned to the console

.EXAMPLE
    .\Invoke-AgentInventoryExample.ps1 -SiteName 'Contoso - HQ'

    Returns the agent inventory of the Contoso - HQ site to the console

.EXAMPLE
    .\Invoke-AgentInventoryExample.ps1 -SiteName 'Contoso - HQ' -Path .\Contoso-HQ-Agents.csv

    Returns the agent inventory of the Contoso - HQ site & saves it to a CSV file

.NOTES
    N/A

.INPUTS
    N/A

.OUTPUTS
    Console, CSV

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
        [string]$Path
    )

#EndRegion  [ Parameters ]

    Write-Verbose ''
    Write-Verbose "START - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
    Write-Verbose ''
    Write-Verbose " - (0/3) - $(Get-Date -Format MM-dd-HH:mm) - Setting up prerequisites"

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

    Write-Verbose " - (1/3) - $(Get-Date -Format MM-dd-HH:mm) - Finding the site"

#Region     [ Find the Site ]

    # The name parameter is an exact match, so only the requested site is returned
    $Site = @((Get-SentinelOneSites -Name $SiteName -Limit 5).sites)

    if ($Site.Count -ne 1) {
        Write-Error "Expected exactly one site named [ $SiteName ] but found [ $($Site.Count) ]"
        exit 1
    }

#EndRegion  [ Find the Site ]

    Write-Verbose " - (2/3) - $(Get-Date -Format MM-dd-HH:mm) - Getting agents"

#Region     [ Agents ]

    $Agents = Get-SentinelOneAgents -SiteIds $Site[0].id -Limit 1000 -AllResults

    $Inventory = foreach ($Agent in $Agents) {
        [PSCustomObject]@{
            ComputerName    = $Agent.computerName
            OS              = $Agent.osName
            OSVersion       = $Agent.osRevision
            AgentVersion    = $Agent.agentVersion
            Group           = $Agent.groupName
            IsActive        = $Agent.isActive
            IsUpToDate      = $Agent.isUpToDate
            NetworkStatus   = $Agent.networkStatus
            LastActiveDate  = $Agent.lastActiveDate
            Id              = $Agent.id
        }
    }

#EndRegion  [ Agents ]

    Write-Verbose " - (3/3) - $(Get-Date -Format MM-dd-HH:mm) - Done, found [ $(@($Inventory).Count) ] agents"

#Region     [ Output ]

    if ($Path) { $Inventory | Export-Csv -Path $Path -NoTypeInformation }

    $Inventory

#EndRegion  [ Output ]

Write-Verbose ''
Write-Verbose "END - $(Get-Date -Format yyyy-MM-dd-HH:mm)"
Write-Verbose ''

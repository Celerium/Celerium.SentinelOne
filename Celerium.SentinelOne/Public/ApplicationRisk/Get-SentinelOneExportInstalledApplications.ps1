function Get-SentinelOneExportInstalledApplications {
<#
    .SYNOPSIS
        Export Applications

    .DESCRIPTION
        The Get-SentinelOneExportInstalledApplications cmdlet invokes the GET method of the /web/api/v2.1/export/installed-applications endpoint (Export Applications)

        Export the list of applications installed on endpoints with Application Risk-enabled Agents and their properties, including the CVEs for each application that requires a patch. The CSV file is stored on the Management. Application Risk requires Complete SKU.
        This feature is in EA. To join the EA program, contact your SentinelOne Sales Rep.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Ids
        Filter by application IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER OsTypes
        Filter by OS types. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER OsTypesNin
        Filter not by OS types. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER AgentMachineTypes
        Filter by endpoint machine types. Example: "unknown".

        Allowed values:
        'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

    .PARAMETER AgentMachineTypesNin
        Filter not by endpoint machine types. Example: "unknown".

        Allowed values:
        'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

    .PARAMETER InstalledAtBetween
        Filter by installation date range

    .PARAMETER Types
        Filter by application types. Example: "app".

        Allowed values:
        'app', 'kb', 'patch', 'chromeExtension', 'edgeExtension', 'firefoxExtension', 'safariExtension'

    .PARAMETER TypesNin
        Filter not by application types. Example: "app".

        Allowed values:
        'app', 'kb', 'patch', 'chromeExtension', 'edgeExtension', 'firefoxExtension', 'safariExtension'

    .PARAMETER RiskLevels
        Filter by risk. Example: "none".

        Allowed values:
        'none', 'low', 'medium', 'high', 'critical'

    .PARAMETER RiskLevelsNin
        Filter not by risk. Example: "none".

        Allowed values:
        'none', 'low', 'medium', 'high', 'critical'

    .PARAMETER SizeBetween
        Filter by application size range (bytes). Example: "1024-104856".

    .PARAMETER AgentIsDecommissioned
        Include active agents, decommissioned or both. Example: "True,False".

    .PARAMETER NameContains
        Free-text filter by application name (supports multiple values). Example: "calc".

    .PARAMETER VersionContains
        Free-text filter by application version (supports multiple values). Example: "1.22.333,build".

    .PARAMETER PublisherContains
        Free-text filter by application publisher (supports multiple values). Example: "Sentinel".

    .PARAMETER AgentComputerNameContains
        Free-text filter by computer name (supports multiple values). Example: "john-office,WIN".

    .PARAMETER AgentUuidContains
        Free-text filter by agent UUID (supports multiple values). Example: "e92-01928,b055".

    .PARAMETER AgentOsVersionContains
        Free-text filter by OS full name and version (supports multiple values). Example: "Service Pack 1".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneExportInstalledApplications

        Returns the result of the /web/api/v2.1/export/installed-applications endpoint

    .EXAMPLE
        Get-SentinelOneExportInstalledApplications -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/export/installed-applications endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/export/installed-applications
        Required permissions : Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationRisk/Get-SentinelOneExportInstalledApplications.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ExportInstalledApplications')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper')]
        [string[]]$AgentMachineTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper')]
        [string[]]$AgentMachineTypesNin,

        [Parameter(Mandatory = $false)]
        [Alias('installedAt__between')]
        [string]$InstalledAtBetween,

        [Parameter(Mandatory = $false)]
        [ValidateSet('app', 'kb', 'patch', 'chromeExtension', 'edgeExtension', 'firefoxExtension', 'safariExtension')]
        [string[]]$Types,

        [Parameter(Mandatory = $false)]
        [ValidateSet('app', 'kb', 'patch', 'chromeExtension', 'edgeExtension', 'firefoxExtension', 'safariExtension')]
        [string[]]$TypesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'low', 'medium', 'high', 'critical')]
        [string[]]$RiskLevels,

        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'low', 'medium', 'high', 'critical')]
        [string[]]$RiskLevelsNin,

        [Parameter(Mandatory = $false)]
        [Alias('size__between')]
        [string]$SizeBetween,

        [Parameter(Mandatory = $false)]
        [bool[]]$AgentIsDecommissioned,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('version__contains')]
        [string[]]$VersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('publisher__contains')]
        [string[]]$PublisherContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentComputerName__contains')]
        [string[]]$AgentComputerNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentUuid__contains')]
        [string[]]$AgentUuidContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentOsVersion__contains')]
        [string[]]$AgentOsVersionContains,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/export/installed-applications"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'InstalledAtBetween' = 'installedAt__between'; 'SizeBetween' = 'size__between'; 'NameContains' = 'name__contains'; 'VersionContains' = 'version__contains'; 'PublisherContains' = 'publisher__contains'; 'AgentComputerNameContains' = 'agentComputerName__contains'; 'AgentUuidContains' = 'agentUuid__contains'; 'AgentOsVersionContains' = 'agentOsVersion__contains' }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

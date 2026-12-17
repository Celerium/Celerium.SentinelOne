function Get-SentinelOneInstalledApplications {
<#
    .SYNOPSIS
        [DEPRECATED] Get Applications

    .DESCRIPTION
        The Get-SentinelOneInstalledApplications cmdlet invokes the GET method of the /web/api/v2.1/installed-applications endpoint ([DEPRECATED] Get Applications)

        Get the applications, and their data (such as risk level), installed on endpoints with Application Risk-enabled Agents that match the filter. SentinelOne Application Risk lets you monitor applications installed on endpoints. Applications not updated with the latest patches are vulnerable to exploits. With SentinelOne Application Risk you can see all applications to be patched, on all endpoints or on a specific endpoint. The Agent takes a snapshot of the endpoint application data and checks for vulnerabilities in the SentinelOne Cloud. When the Agent detects a change to the application data, it sends a diff to the Management.
        Application Risk requires Complete SKU. This feature is in EA. To join the EA program, contact your SentinelOne Sales Rep.

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'installedAt', 'type', 'name', 'publisher', 'version', 'size', 'agentComputerName', 'riskLevel', 'createdAt', 'updatedAt'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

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

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneInstalledApplications

        Returns the result of the /web/api/v2.1/installed-applications endpoint

    .EXAMPLE
        Get-SentinelOneInstalledApplications -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/installed-applications endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneInstalledApplications -AllResults

        Returns every item from the /web/api/v2.1/installed-applications endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/installed-applications
        Required permissions : Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationRisk/Get-SentinelOneInstalledApplications.html
#>

    [CmdletBinding()]
    [Alias('Get-S1InstalledApplications')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'installedAt', 'type', 'name', 'publisher', 'version', 'size', 'agentComputerName', 'riskLevel', 'createdAt', 'updatedAt')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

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
        [switch]$AllResults,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/installed-applications"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'InstalledAtBetween' = 'installedAt__between'; 'SizeBetween' = 'size__between'; 'NameContains' = 'name__contains'; 'VersionContains' = 'version__contains'; 'PublisherContains' = 'publisher__contains'; 'AgentComputerNameContains' = 'agentComputerName__contains'; 'AgentUuidContains' = 'agentUuid__contains'; 'AgentOsVersionContains' = 'agentOsVersion__contains' }
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

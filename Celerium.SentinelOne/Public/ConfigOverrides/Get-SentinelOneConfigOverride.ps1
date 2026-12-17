function Get-SentinelOneConfigOverride {
<#
    .SYNOPSIS
        Get Config Overrides

    .DESCRIPTION
        The Get-SentinelOneConfigOverride cmdlet invokes the GET method of the /web/api/v2.1/config-override endpoint (Get Config Overrides)

        There are different ways to override the configuration of an Agent, and the priority of changes depends on the endpoint OS and the version of the installed Agent. Use this command to see the configuration values that are changed for each Agent that matches the filter.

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
        'id', 'createdAt', 'updatedAt', 'name', 'description', 'scope', 'osType', 'agentVersion', 'versionOption', 'config', 'agentId'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER Ids
        List of ids to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AgentIds
        List of Agent IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER CreatedAtLt
        Config Overrides created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Config Overrides created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Config Overrides created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Config Overrides created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Date range for creation time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER NameLike
        Match name partially (substring)

    .PARAMETER DescriptionLike
        Match description partially (substring)

    .PARAMETER OsTypes
        Included OS types. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER AgentVersions
        Included agent versions. Example: "2.5.1.1320".

    .PARAMETER VersionOption
        Version option. Example: "ALL".

        Allowed values:
        'ALL', 'SPECIFIC'

    .PARAMETER Query
        Free text search on fields name, description, agent_version, os_type, config

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneConfigOverride

        Returns the result of the /web/api/v2.1/config-override endpoint

    .EXAMPLE
        Get-SentinelOneConfigOverride -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/config-override endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneConfigOverride -AllResults

        Returns every item from the /web/api/v2.1/config-override endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/config-override
        Required permissions : Policy Override.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ConfigOverrides/Get-SentinelOneConfigOverride.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ConfigOverride')]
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
        [ValidateSet('id', 'createdAt', 'updatedAt', 'name', 'description', 'scope', 'osType', 'agentVersion', 'versionOption', 'config', 'agentId')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentIds,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('name__like')]
        [string]$NameLike,

        [Parameter(Mandatory = $false)]
        [Alias('description__like')]
        [string]$DescriptionLike,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentVersions,

        [Parameter(Mandatory = $false)]
        [ValidateSet('ALL', 'SPECIFIC')]
        [string]$VersionOption,

        [Parameter(Mandatory = $false)]
        [string]$Query,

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

        $ResourceUri = "/web/api/v2.1/config-override"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between'; 'NameLike' = 'name__like'; 'DescriptionLike' = 'description__like' }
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

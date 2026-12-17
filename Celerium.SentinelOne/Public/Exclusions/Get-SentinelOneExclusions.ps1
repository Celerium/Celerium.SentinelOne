function Get-SentinelOneExclusions {
<#
    .SYNOPSIS
        Get Exclusions

    .DESCRIPTION
        The Get-SentinelOneExclusions cmdlet invokes the GET method of the /web/api/v2.1/exclusions endpoint (Get Exclusions)

        Get a list of all the Exclusions that match the filter.
        Note: To filter the results for a scope:
        * Global - Make sure "tenant" is "true" and no other scope ID is given.
        * Account - Make sure "tenant" is "false" and at least one Account ID is given.
        * Site - Make sure "tenant" is "false" and at least one Site ID is given.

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
        'id', 'createdAt', 'updatedAt', 'mode', 'source', 'description', 'pathExclusionType', 'osType', 'scope', 'subfolders', 'type', 'userName', 'scopePath', 'value', 'actions', 'imported', 'applicationName', 'inAppInventory'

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
        List of IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Unified
        Unified

    .PARAMETER Value
        Value

    .PARAMETER CreatedAtLt
        Created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Date range for creation time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER UpdatedAtLt
        Updated before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        Updated before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGt
        Updated after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        Updated after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtBetween
        Date range for update time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER Query
        A free-text search term, will match applicable attributes

    .PARAMETER Type
        Type. Example: "path".

        Allowed values:
        'path', 'certificate', 'browser', 'file_type', 'white_hash', 'dv_exclusions'

    .PARAMETER OsTypes
        List of Os types to filter by. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER Source
        List sources to filter by. Example: "user".

        Allowed values:
        'user', 'cloud', 'action_from_threat', 'catalog', 'performance_insight'

    .PARAMETER UserIds
        List of user ids to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Recommendations
        List of recommendations to filter by. Example: "Not recommended".

        Allowed values:
        'Not recommended', 'Not allowed', 'NONE', 'duplicated_value_sha1', 'duplicated_value_sha256', 'duplicated_value_sha1_sha256', 'Duplication'

    .PARAMETER ValueContains
        Free-text filter by value

    .PARAMETER DescriptionContains
        Free-text filter by description

    .PARAMETER UserContains
        Free-text filter by user name

    .PARAMETER Types
        Type in. Example: "path".

        Allowed values:
        'path', 'certificate', 'browser', 'file_type', 'white_hash', 'dv_exclusions'

    .PARAMETER Modes
        List of modes to filter by (Path exclusions only). Example: "suppress".

        Allowed values:
        'suppress', 'suppress_dynamic_only', 'suppress_dfi_only', 'disable_in_process_monitor', 'disable_in_process_monitor_deep', 'disable_all_monitors', 'disable_all_monitors_deep', 'suppress_app_control', 'suppress_drift_detection'

    .PARAMETER PathExclusionTypes
        List of excluded paths in an exclusion (Path exclusions only). Example: "file".

        Allowed values:
        'file', 'folder', 'subfolders'

    .PARAMETER IncludeParents
        Return filters from parent scope levels (Default: false)

    .PARAMETER IncludeChildren
        Return filters from children scope levels (Default: false)

    .PARAMETER Imported
        Filter by import status: true (imported), false (not imported), or both for multiselect

    .PARAMETER ApplicationNameContains
        Free-text filter by application name

    .PARAMETER InAppInventory
        Found or Not found - indicates if this exclusion is related to an application found in the scope's Application Inventory.

    .PARAMETER ModeType
        Mode type. Example: "all".

        Allowed values:
        'all', 'suppression', 'agent_interoperability', 'binary_vault', 'endpoint'

    .PARAMETER ChildProcess
        Child process

    .PARAMETER ThreatType
        Threat type in. Example: "EDR".

        Allowed values:
        'EDR', 'IDR'

    .PARAMETER Engines
        Engine in. Example: "suppress".

        Allowed values:
        'suppress', 'suppress_dfi_only', 'suppress_dynamic_only', 'suppress_app_control', 'suppress_drift_detection', 'ad_secure_ep'

    .PARAMETER InteractionLevel
        Interaction level in. Example: "disable_all_monitors".

        Allowed values:
        'disable_all_monitors', 'disable_in_process_monitor', 'identity_only'

    .PARAMETER Conditions
        Conditions in. Example: "white_hash".

        Allowed values:
        'white_hash', 'path', 'certificate', 'file_type', 'browser', 'commandline', 'container_native', 'user', 'host', 'process'

    .PARAMETER ExclusionNameContains
        Exclusion name like any

    .PARAMETER NotRecommended
        Not recommended in. Example: "Not recommended".

        Allowed values:
        'Not recommended', 'Not allowed', 'NONE', 'duplicated_value_sha1', 'duplicated_value_sha256', 'duplicated_value_sha1_sha256', 'Duplication'

    .PARAMETER ScopePathContains
        Scope path like any

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneExclusions

        Returns the result of the /web/api/v2.1/exclusions endpoint

    .EXAMPLE
        Get-SentinelOneExclusions -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/exclusions endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneExclusions -AllResults

        Returns every item from the /web/api/v2.1/exclusions endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/exclusions
        Required permissions : Exclusions.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Get-SentinelOneExclusions.html
#>

    [CmdletBinding()]
    [Alias('Get-S1Exclusions')]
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
        [ValidateSet('id', 'createdAt', 'updatedAt', 'mode', 'source', 'description', 'pathExclusionType', 'osType', 'scope', 'subfolders', 'type', 'userName', 'scopePath', 'value', 'actions', 'imported', 'applicationName', 'inAppInventory')]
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
        [bool]$Unified,

        [Parameter(Mandatory = $false)]
        [string]$Value,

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
        [Alias('updatedAt__lt')]
        [string]$UpdatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lte')]
        [string]$UpdatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gt')]
        [string]$UpdatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gte')]
        [string]$UpdatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__between')]
        [string]$UpdatedAtBetween,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('path', 'certificate', 'browser', 'file_type', 'white_hash', 'dv_exclusions')]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('user', 'cloud', 'action_from_threat', 'catalog', 'performance_insight')]
        [string[]]$Source,

        [Parameter(Mandatory = $false)]
        [string[]]$UserIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not recommended', 'Not allowed', 'NONE', 'duplicated_value_sha1', 'duplicated_value_sha256', 'duplicated_value_sha1_sha256', 'Duplication')]
        [string[]]$Recommendations,

        [Parameter(Mandatory = $false)]
        [Alias('value__contains')]
        [string[]]$ValueContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [Alias('user__contains')]
        [string[]]$UserContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('path', 'certificate', 'browser', 'file_type', 'white_hash', 'dv_exclusions')]
        [string[]]$Types,

        [Parameter(Mandatory = $false)]
        [ValidateSet('suppress', 'suppress_dynamic_only', 'suppress_dfi_only', 'disable_in_process_monitor', 'disable_in_process_monitor_deep', 'disable_all_monitors', 'disable_all_monitors_deep', 'suppress_app_control', 'suppress_drift_detection')]
        [string[]]$Modes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('file', 'folder', 'subfolders')]
        [string[]]$PathExclusionTypes,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeParents,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeChildren,

        [Parameter(Mandatory = $false)]
        [bool[]]$Imported,

        [Parameter(Mandatory = $false)]
        [Alias('applicationName__contains')]
        [string[]]$ApplicationNameContains,

        [Parameter(Mandatory = $false)]
        [bool]$InAppInventory,

        [Parameter(Mandatory = $false)]
        [ValidateSet('all', 'suppression', 'agent_interoperability', 'binary_vault', 'endpoint')]
        [string]$ModeType,

        [Parameter(Mandatory = $false)]
        [bool]$ChildProcess,

        [Parameter(Mandatory = $false)]
        [ValidateSet('EDR', 'IDR')]
        [string[]]$ThreatType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('suppress', 'suppress_dfi_only', 'suppress_dynamic_only', 'suppress_app_control', 'suppress_drift_detection', 'ad_secure_ep')]
        [string[]]$Engines,

        [Parameter(Mandatory = $false)]
        [ValidateSet('disable_all_monitors', 'disable_in_process_monitor', 'identity_only')]
        [string[]]$InteractionLevel,

        [Parameter(Mandatory = $false)]
        [ValidateSet('white_hash', 'path', 'certificate', 'file_type', 'browser', 'commandline', 'container_native', 'user', 'host', 'process')]
        [string[]]$Conditions,

        [Parameter(Mandatory = $false)]
        [Alias('exclusionName__contains')]
        [string[]]$ExclusionNameContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not recommended', 'Not allowed', 'NONE', 'duplicated_value_sha1', 'duplicated_value_sha256', 'duplicated_value_sha1_sha256', 'Duplication')]
        [string[]]$NotRecommended,

        [Parameter(Mandatory = $false)]
        [Alias('scopePath__contains')]
        [string[]]$ScopePathContains,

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

        $ResourceUri = "/web/api/v2.1/exclusions"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between'; 'UpdatedAtLt' = 'updatedAt__lt'; 'UpdatedAtLte' = 'updatedAt__lte'; 'UpdatedAtGt' = 'updatedAt__gt'; 'UpdatedAtGte' = 'updatedAt__gte'; 'UpdatedAtBetween' = 'updatedAt__between'; 'ValueContains' = 'value__contains'; 'DescriptionContains' = 'description__contains'; 'UserContains' = 'user__contains'; 'ApplicationNameContains' = 'applicationName__contains'; 'ExclusionNameContains' = 'exclusionName__contains'; 'ScopePathContains' = 'scopePath__contains' }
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

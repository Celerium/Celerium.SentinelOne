function Get-SentinelOneUnifiedExclusionsAvailableActions {
<#
    .SYNOPSIS
        Get Exclusion Actions

    .DESCRIPTION
        The Get-SentinelOneUnifiedExclusionsAvailableActions cmdlet invokes the GET method of the /web/api/v2.1/unified-exclusions/available-actions endpoint (Get Exclusion Actions)

        Get a list of available actions for exclusions that match the filter criteria.

    .PARAMETER Create
        Create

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
        'id', 'createdAt', 'updatedAt', 'source', 'description', 'osType', 'scope', 'userName', 'creatorName', 'scopePath', 'notRecommended', 'interactionLevel', 'childProcess', 'reason', 'user', 'threatType', 'engines', 'exclusionName', 'modeType', 'inAppInventory', 'lastHit', 'hits30d', 'hits90d', 'hitsAllTime', 'hygieneFindings'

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

    .PARAMETER IdsNin
        List of IDs to exclude from filter. Example: "225494730938493804,225494730938493915".

    .PARAMETER ExclusionIdentifier
        Filter by the stable exclusion identifier.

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

    .PARAMETER OsTypes
        List of OS types to filter by. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER Source
        List sources to filter by. Example: "user".

        Allowed values:
        'user', 'cloud', 'action_from_threat', 'catalog', 'performance_insight'

    .PARAMETER UserIds
        List of user IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER ModeType
        List of Exclusion Type to filter by: suppression, agent_interoperability, or binary_vault. Include "N/A" to also match exclusions this field doesn't apply to. Example: "all".

        Allowed values:
        'all', 'suppression', 'agent_interoperability', 'binary_vault', 'endpoint', 'N/A'

    .PARAMETER MenuType
        Page-scope (left-menu) exclusion grouping, e.g. 'endpoint' (which covers suppression + agent_interoperability). Combined with modeType (the in-table filter) by intersection. Sending modeType alone keeps the previous behaviour. Example: "all".

        Allowed values:
        'all', 'suppression', 'agent_interoperability', 'binary_vault', 'endpoint'

    .PARAMETER NotRecommended
        List of recommendations to filter by. Example: "Not recommended".

        Allowed values:
        'Not recommended', 'Not allowed', 'NONE', 'duplicated_value_sha1', 'duplicated_value_sha256', 'duplicated_value_sha1_sha256', 'Duplication'

    .PARAMETER Warnings
        List of warnings to filter by. Example: "Not allowed".

        Allowed values:
        'Not allowed', 'Not recommended', 'Duplication', 'NONE'

    .PARAMETER PathExclusionTypes
        List of excluded paths in an exclusion to filter by. Applies only to EDR exclusions of type path. Include "N/A" to also match exclusions this field doesn't apply to. Example: "file".

        Allowed values:
        'file', 'folder', 'subfolders', 'N/A'

    .PARAMETER ThreatType
        List of threat types to filter by. Example: "EDR".

        Allowed values:
        'EDR', 'IDR'

    .PARAMETER Engines
        List of engines to filter by. Include "N/A" to also match exclusions this field doesn't apply to. Example: "suppress".

        Allowed values:
        'suppress', 'suppress_dfi_only', 'suppress_dynamic_only', 'suppress_app_control', 'suppress_drift_detection', 'ad_secure_ep', 'N/A'

    .PARAMETER InteractionLevel
        List of interaction levels to filter by. Include "N/A" to also match exclusions this field doesn't apply to. Example: "disable_all_monitors".

        Allowed values:
        'disable_all_monitors', 'disable_in_process_monitor', 'identity_only', 'N/A'

    .PARAMETER IncludeParents
        Return filters from parent scope levels (Default: false).

    .PARAMETER IncludeChildren
        Return filters from children scope levels (Default: false).

    .PARAMETER Imported
        Indicates if the exclusion was imported by a bulk operation or not. You can filter by this.

    .PARAMETER Conditions
        List of conditions to filter by. Example: "white_hash".

        Allowed values:
        'white_hash', 'path', 'certificate', 'file_type', 'browser', 'commandline', 'container_native', 'user', 'host', 'process'

    .PARAMETER ChildProcess
        Indicates if the exclusion applies to child processes or not. You can filter by this. Include "N/A" to also match exclusions this field doesn't apply to.

    .PARAMETER ChildProcessIn
        List of child-process values to filter by, e.g. True,False,N/A. Prefer this over the singular childProcess param when N/A must be included. Example: "True".

        Allowed values:
        'True', 'False', 'N/A'

    .PARAMETER InAppInventory
        Indicates if the exclusion is related to an application found in the scope's Application Inventory or not. You can filter by this.

    .PARAMETER ExclusionNameContains
        Free-text filter by exclusion name.

    .PARAMETER ApplicationNameContains
        Free-text filter by application name.

    .PARAMETER ValueContains
        Free-text filter by value.

    .PARAMETER PodNameContains
        Free-text filter by pod name.

    .PARAMETER ContainerNameContains
        Free-text filter by container name.

    .PARAMETER NamespaceContains
        Free-text filter by namespace.

    .PARAMETER Sha256ImageContains
        Free-text filter by SHA-256 of an image.

    .PARAMETER FullImageNameContains
        Free-text filter by full image URI.

    .PARAMETER LabelsKeyContains
        Free-text filter by label key.

    .PARAMETER LabelsValueContains
        Free-text filter by label value.

    .PARAMETER CmdlineValueContains
        Free-text filter by nested cmdline value.

    .PARAMETER PathValueContains
        Free-text filter by nested path value.

    .PARAMETER DescriptionContains
        Free-text filter by description.

    .PARAMETER UserContains
        Free-text filter by username.

    .PARAMETER CreatorContains
        Free-text filter by creator name.

    .PARAMETER ScopePathContains
        Free-text filter by scope path.

    .PARAMETER Tags
        Filter exclusions by their assigned tags. Given in form of a JSON where each key represents a tag key, and each value represents a list of string values to filter by. To filter by unassigned tag values, use __nin suffix in the tag key. Example: "{"key1": ["value1_1", "value1_2"], "key2__nin": ["value2"]}".

    .PARAMETER HasTags
        Include only Exclusions that have any tags assigned if True, or none if False

    .PARAMETER TagIds
        List of tag IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER CountsFor
        comma-separated list of fields to be shown. Example: "threatType,interactionLevel".

    .PARAMETER TagsByGroup
        Group exclusions by their assigned tags. Given in form of a JSON where each key represents a tag key, and each value represents a list of string values to filter by. . Example: "{"key1": ["value1_1", "value1_2"], "key2": ["value2"]}".

    .PARAMETER HasTagsByGroup
        Include Exclusions that have any tags assigned if True, or none if False

    .PARAMETER LastHitLt
        Last hit before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastHitLte
        Last hit before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastHitBetween
        Date range for update time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1775676749738-1775676848156".

    .PARAMETER Hits30dBetween
        Inclusive range for number of hits within the past 30 days. Example: "6-9".

    .PARAMETER Hits90dBetween
        Inclusive range for number of hits within the past 90 days. Example: "13-37".

    .PARAMETER HitsAllTimeBetween
        Inclusive range for all-time number of hits. Example: "678-9998212".

    .PARAMETER HygieneFindings
        List of hygiene findings to filter by. Matches exclusions that have ANY (not all) of the given findings. In addition to the stored finding values (RISKY, REDUNDANT, STALE), accepts the HEALTHY sentinel, which matches exclusions with an empty hygieneFindings array. Example: "RISKY".

        Allowed values:
        'RISKY', 'REDUNDANT', 'STALE', 'HEALTHY'

    .PARAMETER SelectAll
        When true, calculate actions for all exclusions matching filters (not just selected IDs).

        Default value: False

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUnifiedExclusionsAvailableActions -Create $true

        Returns the result of the /web/api/v2.1/unified-exclusions/available-actions endpoint

    .EXAMPLE
        Get-SentinelOneUnifiedExclusionsAvailableActions -Create $true -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/unified-exclusions/available-actions endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneUnifiedExclusionsAvailableActions -Create $true -AllResults

        Returns every item from the /web/api/v2.1/unified-exclusions/available-actions endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/unified-exclusions/available-actions
        Required permissions : Exclusions.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Get-SentinelOneUnifiedExclusionsAvailableActions.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UnifiedExclusionsAvailableActions')]
    param (
        [Parameter(Mandatory = $true)]
        [bool]$Create,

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
        [ValidateSet('id', 'createdAt', 'updatedAt', 'source', 'description', 'osType', 'scope', 'userName', 'creatorName', 'scopePath', 'notRecommended', 'interactionLevel', 'childProcess', 'reason', 'user', 'threatType', 'engines', 'exclusionName', 'modeType', 'inAppInventory', 'lastHit', 'hits30d', 'hits90d', 'hitsAllTime', 'hygieneFindings')]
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
        [string[]]$IdsNin,

        [Parameter(Mandatory = $false)]
        [string]$ExclusionIdentifier,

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
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('user', 'cloud', 'action_from_threat', 'catalog', 'performance_insight')]
        [string[]]$Source,

        [Parameter(Mandatory = $false)]
        [string[]]$UserIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('all', 'suppression', 'agent_interoperability', 'binary_vault', 'endpoint', 'N/A')]
        [string[]]$ModeType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('all', 'suppression', 'agent_interoperability', 'binary_vault', 'endpoint')]
        [string[]]$MenuType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not recommended', 'Not allowed', 'NONE', 'duplicated_value_sha1', 'duplicated_value_sha256', 'duplicated_value_sha1_sha256', 'Duplication')]
        [string[]]$NotRecommended,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not allowed', 'Not recommended', 'Duplication', 'NONE')]
        [string[]]$Warnings,

        [Parameter(Mandatory = $false)]
        [ValidateSet('file', 'folder', 'subfolders', 'N/A')]
        [string[]]$PathExclusionTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('EDR', 'IDR')]
        [string[]]$ThreatType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('suppress', 'suppress_dfi_only', 'suppress_dynamic_only', 'suppress_app_control', 'suppress_drift_detection', 'ad_secure_ep', 'N/A')]
        [string[]]$Engines,

        [Parameter(Mandatory = $false)]
        [ValidateSet('disable_all_monitors', 'disable_in_process_monitor', 'identity_only', 'N/A')]
        [string[]]$InteractionLevel,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeParents,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeChildren,

        [Parameter(Mandatory = $false)]
        [bool]$Imported,

        [Parameter(Mandatory = $false)]
        [ValidateSet('white_hash', 'path', 'certificate', 'file_type', 'browser', 'commandline', 'container_native', 'user', 'host', 'process')]
        [string[]]$Conditions,

        [Parameter(Mandatory = $false)]
        [bool]$ChildProcess,

        [Parameter(Mandatory = $false)]
        [Alias('childProcess__in')]
        [ValidateSet('True', 'False', 'N/A')]
        [string[]]$ChildProcessIn,

        [Parameter(Mandatory = $false)]
        [bool]$InAppInventory,

        [Parameter(Mandatory = $false)]
        [Alias('exclusionName__contains')]
        [string[]]$ExclusionNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('applicationName__contains')]
        [string[]]$ApplicationNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('value__contains')]
        [string[]]$ValueContains,

        [Parameter(Mandatory = $false)]
        [Alias('podName__contains')]
        [string[]]$PodNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('containerName__contains')]
        [string[]]$ContainerNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('namespace__contains')]
        [string[]]$NamespaceContains,

        [Parameter(Mandatory = $false)]
        [Alias('sha256Image__contains')]
        [string[]]$Sha256ImageContains,

        [Parameter(Mandatory = $false)]
        [Alias('fullImageName__contains')]
        [string[]]$FullImageNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('labelsKey__contains')]
        [string[]]$LabelsKeyContains,

        [Parameter(Mandatory = $false)]
        [Alias('labelsValue__contains')]
        [string[]]$LabelsValueContains,

        [Parameter(Mandatory = $false)]
        [Alias('cmdlineValue__contains')]
        [string[]]$CmdlineValueContains,

        [Parameter(Mandatory = $false)]
        [Alias('pathValue__contains')]
        [string[]]$PathValueContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [Alias('user__contains')]
        [string[]]$UserContains,

        [Parameter(Mandatory = $false)]
        [Alias('creator__contains')]
        [string[]]$CreatorContains,

        [Parameter(Mandatory = $false)]
        [Alias('scopePath__contains')]
        [string[]]$ScopePathContains,

        [Parameter(Mandatory = $false)]
        [string]$Tags,

        [Parameter(Mandatory = $false)]
        [bool]$HasTags,

        [Parameter(Mandatory = $false)]
        [string[]]$TagIds,

        [Parameter(Mandatory = $false)]
        [string]$CountsFor,

        [Parameter(Mandatory = $false)]
        [string]$TagsByGroup,

        [Parameter(Mandatory = $false)]
        [bool]$HasTagsByGroup,

        [Parameter(Mandatory = $false)]
        [Alias('lastHit__lt')]
        [string]$LastHitLt,

        [Parameter(Mandatory = $false)]
        [Alias('lastHit__lte')]
        [string]$LastHitLte,

        [Parameter(Mandatory = $false)]
        [Alias('lastHit__between')]
        [string]$LastHitBetween,

        [Parameter(Mandatory = $false)]
        [Alias('hits30d__between')]
        [string]$Hits30dBetween,

        [Parameter(Mandatory = $false)]
        [Alias('hits90d__between')]
        [string]$Hits90dBetween,

        [Parameter(Mandatory = $false)]
        [Alias('hitsAllTime__between')]
        [string]$HitsAllTimeBetween,

        [Parameter(Mandatory = $false)]
        [ValidateSet('RISKY', 'REDUNDANT', 'STALE', 'HEALTHY')]
        [string[]]$HygieneFindings,

        [Parameter(Mandatory = $false)]
        [bool]$SelectAll,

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

        $ResourceUri = "/web/api/v2.1/unified-exclusions/available-actions"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between'; 'UpdatedAtLt' = 'updatedAt__lt'; 'UpdatedAtLte' = 'updatedAt__lte'; 'UpdatedAtGt' = 'updatedAt__gt'; 'UpdatedAtGte' = 'updatedAt__gte'; 'UpdatedAtBetween' = 'updatedAt__between'; 'ChildProcessIn' = 'childProcess__in'; 'ExclusionNameContains' = 'exclusionName__contains'; 'ApplicationNameContains' = 'applicationName__contains'; 'ValueContains' = 'value__contains'; 'PodNameContains' = 'podName__contains'; 'ContainerNameContains' = 'containerName__contains'; 'NamespaceContains' = 'namespace__contains'; 'Sha256ImageContains' = 'sha256Image__contains'; 'FullImageNameContains' = 'fullImageName__contains'; 'LabelsKeyContains' = 'labelsKey__contains'; 'LabelsValueContains' = 'labelsValue__contains'; 'CmdlineValueContains' = 'cmdlineValue__contains'; 'PathValueContains' = 'pathValue__contains'; 'DescriptionContains' = 'description__contains'; 'UserContains' = 'user__contains'; 'CreatorContains' = 'creator__contains'; 'ScopePathContains' = 'scopePath__contains'; 'LastHitLt' = 'lastHit__lt'; 'LastHitLte' = 'lastHit__lte'; 'LastHitBetween' = 'lastHit__between'; 'Hits30dBetween' = 'hits30d__between'; 'Hits90dBetween' = 'hits90d__between'; 'HitsAllTimeBetween' = 'hitsAllTime__between' }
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

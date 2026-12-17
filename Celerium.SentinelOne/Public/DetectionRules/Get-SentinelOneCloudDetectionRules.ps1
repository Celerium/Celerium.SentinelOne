function Get-SentinelOneCloudDetectionRules {
<#
    .SYNOPSIS
        Get Rules

    .DESCRIPTION
        The Get-SentinelOneCloudDetectionRules cmdlet invokes the GET method of the /web/api/v2.1/cloud-detection/rules endpoint (Get Rules)

        Get a list of Custom Detection Rules for a given scope.
        Note: You can create and see rules only for your highest available scope. For example, if your username has an access level of scope Account, you cannot see rules created for the Global scope or rules created for a specific Site.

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
        'id', 'name', 'status', 'expirationMode', 'expired', 'queryType', 'reachedLimit', 'statusReason', 'severity', 'expiration', 'createdAt', 'updatedAt', 'generatedAlerts', 'description', 'scopeHierarchy', 'scope', 'activeResponse', 'lastAlertTime', 'queryLang'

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

    .PARAMETER PlatformRuleIds
        platform rule ids. Example: "225494730938493804,225494730938493915".

    .PARAMETER ExcludeIds
        List of entity ids to exclude from select_all. Example: "225494730938493804,225494730938493915".

    .PARAMETER ScopeId
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release. Example: "225494730938493804".

    .PARAMETER ScopeLevel
        To filter by scope, enter one or more scopes, separated by commas. Example: "site".

        Allowed values:
        'site', 'account', 'group', 'global'

    .PARAMETER Severities
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release. Example: "Info".

        Allowed values:
        'Info', 'Low', 'Medium', 'High', 'Critical'

    .PARAMETER AttackSurfaces
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release.

    .PARAMETER Sources
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release.

    .PARAMETER Statuses
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release. Example: "Activating".

        Allowed values:
        'Activating', 'Active', 'Disabling', 'Disabled'

    .PARAMETER MitreTactics
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release.

    .PARAMETER S1qlSubstring
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release.

    .PARAMETER DescriptionSubstring
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release.

    .PARAMETER NameSubstring
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release.

    .PARAMETER Tags
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release.

    .PARAMETER Categories
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release. Example: "Events".

        Allowed values:
        'Events', 'Correlation', 'UEBAFirstSeen', 'Scheduled'

    .PARAMETER HideQuery
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release. Example: "Shown".

        Allowed values:
        'Shown', 'Hidden'

    .PARAMETER Labels
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release.

    .PARAMETER ActiveResponse
        The active response status for the rule.

    .PARAMETER Ids
        To filter by Rule ID, enter one or more Rule IDs, separated by commas. Example: "225494730938493804,225494730938493915".

    .PARAMETER Scopes
        To filter by scope, enter one or more scopes, separated by commas. Example: "site".

        Allowed values:
        'site', 'account', 'group', 'global'

    .PARAMETER Status
        To filter by status, enter one or more statuses, separated by commas. Example: "Draft".

        Allowed values:
        'Draft', 'Activating', 'Active', 'Disabling', 'Disabled', 'Deleted', 'Deleting'

    .PARAMETER Severity
        To filter by severity, enter one or more severities, separated by commas. Example: "Info".

        Allowed values:
        'Info', 'Low', 'Medium', 'High', 'Critical'

    .PARAMETER ExpirationMode
        The expiration mode. Example: "Permanent".

        Allowed values:
        'Permanent', 'Temporary'

    .PARAMETER Expired
        Rule expired or not.

    .PARAMETER ReachedLimit
        Rule reached limit or not.

    .PARAMETER QueryType
        Enter a list of query types. Example: "events".

        Allowed values:
        'events', 'correlation', 'uebafirstseen', 'scheduled'

    .PARAMETER QueryLang
        To filter by query language, enter one or more values (e.g. 1.0, 2.0), separated by commas. Example: "1.0".

        Allowed values:
        '1.0', '2.0'

    .PARAMETER ExclusionIds
        Filter by attached Detection Exclusion IDs. Returns rules attached to any of the specified exclusions. Example: "225494730938493804,225494730938493915".

    .PARAMETER NameContains
        Free-text filter by rule name. You can enter multiple values, separated by commas. Example: "Service Pack 1".

    .PARAMETER DescriptionContains
        Free-text filter by rule description. You can enter multiple values, separated by commas. Example: "Service Pack 1".

    .PARAMETER CreatorContains
        Free-text filter by rule creator. You can enter multiple values, separated by commas. Example: "Service Pack 1".

    .PARAMETER UpdaterContains
        Free-text filter by last modifier. You can enter multiple values, separated by commas. Example: "john@example.com".

    .PARAMETER ScopeNameContains
        Free-text filter by scope name. You can enter multiple values, separated by commas. Example: "my-account".

    .PARAMETER S1qlContains
        Free-text filter by S1 query. You can enter multiple values, separated by commas. Example: "Service Pack 1".

    .PARAMETER Query
        Free-text filter by S1 query. You can enter multiple values, separated by commas. Example: "Service Pack 1".

    .PARAMETER CreatedAtGte
        Filter by created-at greater than or equal to a datetime. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Filter by created-at less than or equal to a datetime. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        Filter by last-modified greater than or equal to a datetime. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        Filter by last-modified less than or equal to a datetime. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER FilterBy
        The API ignores this field. It's kept for backward compatibility only, and will be removed in a future release. Example: "Template".

        Allowed values:
        'Template', 'Platform'

    .PARAMETER DisablePagination
        If True, all rules for the requested scope will be returned.

    .PARAMETER IsLegacy
        If True, alertsCount will be retrieved from Star and not from UAM.

        Default value: True

    .PARAMETER IncludeHiddenLogicRules
        If True and isLegacy is True, include rules whose logic is hidden. The query content will still be masked for non-privileged users.

        Default value: False

    .PARAMETER PlatformRuleId
        To filter by the platform rule the rules were created from, enter one or more platform rule IDs, separated by commas. Example: "225494730938493804,225494730938493915".

    .PARAMETER RuleOrigin
        The origin of the rules: "custom" for rules created by the user, "platform" for rules created from a Detection Library (platform) rule. When omitted, only custom rules are returned. Example: "custom".

        Allowed values:
        'custom', 'platform'

    .PARAMETER ScopeInclusion
        Which scopes to return rules from, relative to the requested scope: "all" returns the requested scope and everything above and below it, "selfAndDescendants" returns the requested scope and every level below it. When omitted, behaves as "all". Example: "all".

        Allowed values:
        'all', 'selfAndDescendants'

    .PARAMETER IncludeScheduledRules
        If True, includes scheduled rules. Requires isLegacy=false.

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCloudDetectionRules

        Returns the result of the /web/api/v2.1/cloud-detection/rules endpoint

    .EXAMPLE
        Get-SentinelOneCloudDetectionRules -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/cloud-detection/rules endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneCloudDetectionRules -AllResults

        Returns every item from the /web/api/v2.1/cloud-detection/rules endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/cloud-detection/rules
        Required permissions : Custom Rules.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneCloudDetectionRules.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CloudDetectionRules')]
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
        [ValidateSet('id', 'name', 'status', 'expirationMode', 'expired', 'queryType', 'reachedLimit', 'statusReason', 'severity', 'expiration', 'createdAt', 'updatedAt', 'generatedAlerts', 'description', 'scopeHierarchy', 'scope', 'activeResponse', 'lastAlertTime', 'queryLang')]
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
        [string[]]$PlatformRuleIds,

        [Parameter(Mandatory = $false)]
        [string[]]$ExcludeIds,

        [Parameter(Mandatory = $false)]
        [string]$ScopeId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('site', 'account', 'group', 'global')]
        [string]$ScopeLevel,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Info', 'Low', 'Medium', 'High', 'Critical')]
        [string[]]$Severities,

        [Parameter(Mandatory = $false)]
        [string[]]$AttackSurfaces,

        [Parameter(Mandatory = $false)]
        [string[]]$Sources,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Activating', 'Active', 'Disabling', 'Disabled')]
        [string[]]$Statuses,

        [Parameter(Mandatory = $false)]
        [string[]]$MitreTactics,

        [Parameter(Mandatory = $false)]
        [string]$S1qlSubstring,

        [Parameter(Mandatory = $false)]
        [string]$DescriptionSubstring,

        [Parameter(Mandatory = $false)]
        [string]$NameSubstring,

        [Parameter(Mandatory = $false)]
        [string[]]$Tags,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Events', 'Correlation', 'UEBAFirstSeen', 'Scheduled')]
        [string[]]$Categories,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Shown', 'Hidden')]
        [string]$HideQuery,

        [Parameter(Mandatory = $false)]
        [string[]]$Labels,

        [Parameter(Mandatory = $false)]
        [bool]$ActiveResponse,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [ValidateSet('site', 'account', 'group', 'global')]
        [string[]]$Scopes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Draft', 'Activating', 'Active', 'Disabling', 'Disabled', 'Deleted', 'Deleting')]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Info', 'Low', 'Medium', 'High', 'Critical')]
        [string[]]$Severity,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Permanent', 'Temporary')]
        [string]$ExpirationMode,

        [Parameter(Mandatory = $false)]
        [bool]$Expired,

        [Parameter(Mandatory = $false)]
        [bool]$ReachedLimit,

        [Parameter(Mandatory = $false)]
        [ValidateSet('events', 'correlation', 'uebafirstseen', 'scheduled')]
        [string[]]$QueryType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('1.0', '2.0')]
        [string[]]$QueryLang,

        [Parameter(Mandatory = $false)]
        [string[]]$ExclusionIds,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [Alias('creator__contains')]
        [string[]]$CreatorContains,

        [Parameter(Mandatory = $false)]
        [Alias('updater__contains')]
        [string[]]$UpdaterContains,

        [Parameter(Mandatory = $false)]
        [Alias('scopeName__contains')]
        [string[]]$ScopeNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('s1ql__contains')]
        [string[]]$S1qlContains,

        [Parameter(Mandatory = $false)]
        [string[]]$Query,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gte')]
        [string]$UpdatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lte')]
        [string]$UpdatedAtLte,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Template', 'Platform')]
        [string]$FilterBy,

        [Parameter(Mandatory = $false)]
        [bool]$DisablePagination,

        [Parameter(Mandatory = $false)]
        [bool]$IsLegacy,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeHiddenLogicRules,

        [Parameter(Mandatory = $false)]
        [string[]]$PlatformRuleId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('custom', 'platform')]
        [string]$RuleOrigin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('all', 'selfAndDescendants')]
        [string]$ScopeInclusion,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeScheduledRules,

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

        $ResourceUri = "/web/api/v2.1/cloud-detection/rules"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'NameContains' = 'name__contains'; 'DescriptionContains' = 'description__contains'; 'CreatorContains' = 'creator__contains'; 'UpdaterContains' = 'updater__contains'; 'ScopeNameContains' = 'scopeName__contains'; 'S1qlContains' = 's1ql__contains'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtLte' = 'createdAt__lte'; 'UpdatedAtGte' = 'updatedAt__gte'; 'UpdatedAtLte' = 'updatedAt__lte' }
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

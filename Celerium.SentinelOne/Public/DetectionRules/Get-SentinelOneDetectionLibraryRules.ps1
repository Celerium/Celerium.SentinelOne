function Get-SentinelOneDetectionLibraryRules {
<#
    .SYNOPSIS
        Get Managed Detection Rules

    .DESCRIPTION
        The Get-SentinelOneDetectionLibraryRules cmdlet invokes the GET method of the /web/api/v2.1/detection-library/rules endpoint (Get Managed Detection Rules)

        Return Catalog Rules for the given scope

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
        'name', 'status', 'statusReason', 'severity', 'description', 'category', 'generatedAlerts', 'raisedIssues', 'lastAlertTime', 'attackSurfaces', 'labels', 'activeResponse', 'createdAt', 'updatedAt', 'mdrCoverage'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        account scope level id. Example: "225494730938493804".

    .PARAMETER SiteIds
        site scope level id. Example: "225494730938493804".

    .PARAMETER PlatformRuleIds
        platform rule ids. Example: "225494730938493804,225494730938493915".

    .PARAMETER CustomRuleIds
        custom rule ids. Example: "225494730938493804,225494730938493915".

    .PARAMETER Severities
        Severities. Example: "Info".

        Allowed values:
        'Info', 'Low', 'Medium', 'High', 'Critical'

    .PARAMETER AttackSurfaces
        To filter by attack surfaces associated with the rule.

    .PARAMETER Sources
        To filter by sources associated with the rule.

    .PARAMETER Statuses
        Statuses. Example: "Activating".

        Allowed values:
        'Activating', 'Active', 'Disabling', 'Disabled'

    .PARAMETER StatusReasons
        To filter by the rule status reason (matches rules whose status reason is any of the given values).

    .PARAMETER MitreTactics
        To filter by sources associated with the rule.

    .PARAMETER DescriptionContains
        To filter by a substring of the rule description

    .PARAMETER S1qlContains
        To filter by a substring of the query content

    .PARAMETER NameContains
        To filter by a substring of the rule name

    .PARAMETER HideQuery
        To filter by hideQuery of the rule params. Example: "Shown".

        Allowed values:
        'Shown', 'Hidden'

    .PARAMETER Categories
        Categories. Example: "Events".

        Allowed values:
        'Events', 'Correlation', 'UEBAFirstSeen', 'Scheduled'

    .PARAMETER Tags
        To filter by tags.

    .PARAMETER Labels
        To filter by labels.

    .PARAMETER CreatedAtGte
        To filter by created-at greater than or equal to a datetime. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        To filter by created-at less than or equal to a datetime. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        To filter by updated-at greater than or equal to a datetime. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        To filter by updated-at less than or equal to a datetime. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ActiveResponse
        The active response status for the rule.

    .PARAMETER MdrCoverage
        To filter by MDR coverage labels.

        Allowed values:
        'noMdrCoverage', 'vigilanceMdr', 'singularityWayfinderMdr'

    .PARAMETER Query
        Free-text filter by All fields(name, description, query content). You can enter multiple values, separated by commas. Example: "Service Pack 1".

    .PARAMETER UseLabels
        If True, use Labels naming instead of Tags (e.g., "Labels" instead of "Tags", "core" instead of "autoDefault").

        Default value: False

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDetectionLibraryRules

        Returns the result of the /web/api/v2.1/detection-library/rules endpoint

    .EXAMPLE
        Get-SentinelOneDetectionLibraryRules -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/detection-library/rules endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneDetectionLibraryRules -AllResults

        Returns every item from the /web/api/v2.1/detection-library/rules endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/detection-library/rules
        Required permissions : Custom Rules.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibraryRules.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DetectionLibraryRules')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 100000)]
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
        [ValidateSet('name', 'status', 'statusReason', 'severity', 'description', 'category', 'generatedAlerts', 'raisedIssues', 'lastAlertTime', 'attackSurfaces', 'labels', 'activeResponse', 'createdAt', 'updatedAt', 'mdrCoverage')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$PlatformRuleIds,

        [Parameter(Mandatory = $false)]
        [string[]]$CustomRuleIds,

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
        [string[]]$StatusReasons,

        [Parameter(Mandatory = $false)]
        [string[]]$MitreTactics,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [Alias('s1ql__contains')]
        [string]$S1qlContains,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string]$NameContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Shown', 'Hidden')]
        [string]$HideQuery,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Events', 'Correlation', 'UEBAFirstSeen', 'Scheduled')]
        [string[]]$Categories,

        [Parameter(Mandatory = $false)]
        [string[]]$Tags,

        [Parameter(Mandatory = $false)]
        [string[]]$Labels,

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
        [bool]$ActiveResponse,

        [Parameter(Mandatory = $false)]
        [ValidateSet('noMdrCoverage', 'vigilanceMdr', 'singularityWayfinderMdr')]
        [string[]]$MdrCoverage,

        [Parameter(Mandatory = $false)]
        [string[]]$Query,

        [Parameter(Mandatory = $false)]
        [bool]$UseLabels,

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

        $ResourceUri = "/web/api/v2.1/detection-library/rules"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'DescriptionContains' = 'description__contains'; 'S1qlContains' = 's1ql__contains'; 'NameContains' = 'name__contains'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtLte' = 'createdAt__lte'; 'UpdatedAtGte' = 'updatedAt__gte'; 'UpdatedAtLte' = 'updatedAt__lte' }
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

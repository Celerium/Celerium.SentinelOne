function Get-SentinelOneDetectionLibraryTemplateRules {
<#
    .SYNOPSIS
        Get Template Detection Rules

    .DESCRIPTION
        The Get-SentinelOneDetectionLibraryTemplateRules cmdlet invokes the GET method of the /web/api/v2.1/detection-library/template-rules endpoint (Get Template Detection Rules)

        Return Template Detection Rules for the given scope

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

    .PARAMETER PlatformRuleIds
        platform rule ids. Example: "225494730938493804,225494730938493915".

    .PARAMETER ExcludeIds
        List of entity ids to exclude from select_all. Example: "225494730938493804,225494730938493915".

    .PARAMETER ScopeId
        The Account, Site, or Group ID, depending on the scope. Null if the scope is Global. Example: "225494730938493804".

    .PARAMETER ScopeLevel
        To filter by scope, enter one or more scopes, separated by commas. Example: "site".

        Allowed values:
        'site', 'account', 'group', 'global'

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

    .PARAMETER S1qlContains
        To filter by a substring of the query content

    .PARAMETER DescriptionContains
        To filter by a substring of the rule description

    .PARAMETER RuleNameSubstring
        To filter by a substring of the rule name

    .PARAMETER Tags
        To filter by tags associated with the rule.

    .PARAMETER Categories
        Categories. Example: "Events".

        Allowed values:
        'Events', 'Correlation', 'UEBAFirstSeen', 'Scheduled'

    .PARAMETER HideQuery
        To filter by hideQuery of the rule params. Example: "Shown".

        Allowed values:
        'Shown', 'Hidden'

    .PARAMETER Labels
        To filter by labels.

    .PARAMETER ActiveResponse
        The active response status for the rule.

    .PARAMETER MdrCoverage
        To filter by MDR coverage labels associated with the rule.

        Allowed values:
        'noMdrCoverage', 'vigilanceMdr', 'singularityWayfinderMdr'

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDetectionLibraryTemplateRules

        Returns the result of the /web/api/v2.1/detection-library/template-rules endpoint

    .EXAMPLE
        Get-SentinelOneDetectionLibraryTemplateRules -Limit 10

        Returns the result of the /web/api/v2.1/detection-library/template-rules endpoint limited to the defined number of items

    .EXAMPLE
        Get-SentinelOneDetectionLibraryTemplateRules -AllResults

        Returns every item from the /web/api/v2.1/detection-library/template-rules endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/detection-library/template-rules
        Required permissions : Custom Rules.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibraryTemplateRules.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DetectionLibraryTemplateRules')]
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
        [string[]]$StatusReasons,

        [Parameter(Mandatory = $false)]
        [string[]]$MitreTactics,

        [Parameter(Mandatory = $false)]
        [Alias('s1ql__contains')]
        [string]$S1qlContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [string]$RuleNameSubstring,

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
        [ValidateSet('noMdrCoverage', 'vigilanceMdr', 'singularityWayfinderMdr')]
        [string[]]$MdrCoverage,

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

        $ResourceUri = "/web/api/v2.1/detection-library/template-rules"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'S1qlContains' = 's1ql__contains'; 'DescriptionContains' = 'description__contains' }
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

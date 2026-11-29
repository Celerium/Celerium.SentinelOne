function Get-SentinelOneReports {
<#
    .SYNOPSIS
        Get Default Reports

    .DESCRIPTION
        The Get-SentinelOneReports cmdlet invokes the GET method of the /web/api/v2.1/reports endpoint (Get Default Reports)

        Get the default reports that match the filter and the data of the reports. Default Reports require Reports permission and appropriate license. Use this command to get the ID of reports to use in other commands. Other data in the response: schedule, Insight Type, name and ID of the user who created the report, the date range, and more.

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
        'id', 'name', 'sites', 'frequency', 'interval', 'scope', 'createdAt', 'scheduleType', 'status'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Id
        Id. Example: "225494730938493804".

    .PARAMETER CreatedAtLte
        Created at lte. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Created at gte. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER Name
        Name

    .PARAMETER Scope
        Scope. Example: "group".

        Allowed values:
        'group', 'site', 'account', 'tenant'

    .PARAMETER Frequency
        Frequency. Example: "manually".

        Allowed values:
        'manually', 'weekly', 'monthly'

    .PARAMETER Interval
        Interval

    .PARAMETER FromDate
        From date. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ToDate
        To date. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER Query
        Query

    .PARAMETER ScheduleType
        Report type. Example: "manually".

        Allowed values:
        'manually', 'scheduled'

    .PARAMETER TaskId
        Task id. Example: "225494730938493804".

    .PARAMETER Ids
        Id in. Example: "225494730938493804,225494730938493915".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneReports

        Returns the result of the /web/api/v2.1/reports endpoint

    .EXAMPLE
        Get-SentinelOneReports -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/reports endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneReports -AllResults

        Returns every item from the /web/api/v2.1/reports endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/reports
        Required permissions : Reports Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Reports/Get-SentinelOneReports.html
#>

    [CmdletBinding()]
    [Alias('Get-S1Reports')]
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
        [ValidateSet('id', 'name', 'sites', 'frequency', 'interval', 'scope', 'createdAt', 'scheduleType', 'status')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [ValidateSet('group', 'site', 'account', 'tenant')]
        [string]$Scope,

        [Parameter(Mandatory = $false)]
        [ValidateSet('manually', 'weekly', 'monthly')]
        [string]$Frequency,

        [Parameter(Mandatory = $false)]
        [string]$Interval,

        [Parameter(Mandatory = $false)]
        [string]$FromDate,

        [Parameter(Mandatory = $false)]
        [string]$ToDate,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('manually', 'scheduled')]
        [string]$ScheduleType,

        [Parameter(Mandatory = $false)]
        [string]$TaskId,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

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

        $ResourceUri = "/web/api/v2.1/reports"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGte' = 'createdAt__gte' }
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

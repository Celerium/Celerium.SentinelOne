function Get-SentinelOneReportTasks {
<#
    .SYNOPSIS
        Get Default Report Tasks

    .DESCRIPTION
        The Get-SentinelOneReportTasks cmdlet invokes the GET method of the /web/api/v2.1/report-tasks endpoint (Get Default Report Tasks)

        Get the tasks that were done to generate default reports and to schedule future default reports. Default Reports require Reports permission and appropriate license. Best Practice: Use a filter. Each task includes many lines of data and can quickly fill the page limit. Use this command to get the ID of a report task to use in other commands.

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
        'id', 'name', 'sites', 'frequency', 'day', 'scope', 'createdAt', 'scheduleType', 'status'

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

    .PARAMETER Day
        Day

    .PARAMETER CreatorId
        Creator id. Example: "225494730938493804".

    .PARAMETER CreatorName
        Creator name

    .PARAMETER Query
        Query

    .PARAMETER ScheduleType
        Report type. Example: "manually".

        Allowed values:
        'manually', 'scheduled'

    .PARAMETER Ids
        Id in. Example: "225494730938493804,225494730938493915".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneReportTasks

        Returns the result of the /web/api/v2.1/report-tasks endpoint

    .EXAMPLE
        Get-SentinelOneReportTasks -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/report-tasks endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneReportTasks -AllResults

        Returns every item from the /web/api/v2.1/report-tasks endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/report-tasks
        Required permissions : Reports Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Reports/Get-SentinelOneReportTasks.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ReportTasks')]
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
        [ValidateSet('id', 'name', 'sites', 'frequency', 'day', 'scope', 'createdAt', 'scheduleType', 'status')]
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
        [string]$Day,

        [Parameter(Mandatory = $false)]
        [string]$CreatorId,

        [Parameter(Mandatory = $false)]
        [string]$CreatorName,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('manually', 'scheduled')]
        [string]$ScheduleType,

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

        $ResourceUri = "/web/api/v2.1/report-tasks"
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

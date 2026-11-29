function Get-SentinelOneDvEvents {
<#
    .SYNOPSIS
        [DEPRECATED] Get Events / [DEPRECATED] Get Events By Type

    .DESCRIPTION
        Parameter set [ List ] - The Get-SentinelOneDvEvents cmdlet invokes the GET method of the /web/api/v2.1/dv/events endpoint ([DEPRECATED] Get Events)

        Get all Deep Visibility events from a queryId. You can use this command to send a sub-query, a new query to run on these events. Get the ID from "init-query". See "Create Query and get QueryId".
        For complete documentation, see Query Syntax in the Knowledge Base (support.sentinelone.com) or the Console Help.

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

        Parameter set [ ById ] - The Get-SentinelOneDvEvents cmdlet invokes the GET method of the /web/api/v2.1/dv/events/{event_type} endpoint ([DEPRECATED] Get Events By Type)

        Get Deep Visibility results from the query that matches the given event type. Valid event_type values below shown as "event_type - (objectTypes)":
        process - (Process Exit, Process Modification, Process Creation, Duplicate Process Handle, Duplicate Thread Handle, Open Remote Process Handle, Remote Thread Creation, Remote Process Termination, Command Script)
        ip - (IP Connect, IP Listen)
        file - (File Modification, File Creation, File Scan, File Deletion, File Rename, Pre Execution Detection)
        logins - (Login, Logout)
        url - (GET, OPTIONS, POST, PUT, DELETE, CONNECT, HEAD)
        dns - (DNS Resolved, DNS Unresolved)
        scheduled_task - (Task Register, Task Update, Task Start, Task Trigger, Task Delete)
        registry - (Registry Key Create, Registry Key Rename, Registry Key Delete, Registry Key Export, Registry Key Security Changed, Registry Key Import, Registry Value Modified, Registry Value Create, Registry Value Delete)
        indicators - (Behavioral Indicators)
        module - (Module Load)

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

    .PARAMETER QueryId
        QueryId obtained when creating a query under Create Query. Example: "q1xx2xx3".

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Cursor
        Cursor position returned by the last request. Should be used instead of skip. cursor currently supports sort by with createdAt, pid, processStartTime

    .PARAMETER SubQuery
        Create a sub query to run on the data that was already pulled

    .PARAMETER SortBy
        Events sorted by field. Example: "createdAt".

    .PARAMETER SortOrder
        Event sorting order. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER EventType
        Event type for Autocomplete

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDvEvents -QueryId '1234567890'

        Returns the result of the /web/api/v2.1/dv/events endpoint

    .EXAMPLE
        Get-SentinelOneDvEvents -QueryId '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/dv/events endpoint limited to the defined number of items

    .EXAMPLE
        Get-SentinelOneDvEvents -QueryId '1234567890' -AllResults

        Returns every item from the /web/api/v2.1/dv/events endpoint by following the pagination cursor

    .EXAMPLE
        Get-SentinelOneDvEvents -EventType 'Example' -QueryId '1234567890'

        Returns the result of the /web/api/v2.1/dv/events/{event_type} endpoint

    .EXAMPLE
        Get-SentinelOneDvEvents -EventType 'Example' -QueryId '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/dv/events/{event_type} endpoint limited to the defined number of items

    .EXAMPLE
        Get-SentinelOneDvEvents -EventType 'Example' -QueryId '1234567890' -AllResults

        Returns every item from the /web/api/v2.1/dv/events/{event_type} endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/dv/events
        Endpoint : GET /web/api/v2.1/dv/events/{event_type}
        Required permissions : SDL Data.viewEdr

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvEvents.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-S1DvEvents', 'Get-SentinelOneDvEventsByEventType', 'Get-S1DvEventsByEventType')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('event_type')]
        [ValidateNotNullOrEmpty()]
        [string]$EventType,

        [Parameter(Mandatory = $true, ParameterSetName = 'List')]
        [Parameter(Mandatory = $true, ParameterSetName = 'ById')]
        [ValidateNotNullOrEmpty()]
        [string]$QueryId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [ValidateRange(0, 100000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [string]$Cursor,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [string]$SubQuery,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [string]$SortBy,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/web/api/v2.1/dv/events/$([System.Uri]::EscapeDataString($EventType))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'EventType'
                if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }
            }
            default {
                $ResourceUri = "/web/api/v2.1/dv/events"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters
                if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }
            }
        }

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

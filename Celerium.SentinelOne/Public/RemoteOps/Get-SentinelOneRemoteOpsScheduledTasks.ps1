function Get-SentinelOneRemoteOpsScheduledTasks {
<#
    .SYNOPSIS
        Get available Scheduled Tasks

    .DESCRIPTION
        The Get-SentinelOneRemoteOpsScheduledTasks cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/scheduled-tasks endpoint (Get available Scheduled Tasks)

        Get available Scheduled Tasks

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER ScopeNameContains
        Keyword to search in scope name

    .PARAMETER OutputDestination
        List of the tasks types. Example: "SentinelCloud".

        Allowed values:
        'SentinelCloud', 'Local', 'None', 'SingularityXDR'

    .PARAMETER CreatorId
        IDs of creating user of scheduled task. Example: "225494730938493804,225494730938493915".

    .PARAMETER CreatedAtBetween
        Date range for creation time

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Type
        List of the tasks types. Example: "action".

        Allowed values:
        'action', 'dataCollection', 'artifactCollection', 'forensicsProfile'

    .PARAMETER OsTypes
        List of the OS types. Example: "linux".

        Allowed values:
        'linux', 'macos', 'windows'

    .PARAMETER Ids
        A list of scheduled tasks ids. Example: "225494730938493804,225494730938493915".

    .PARAMETER DescriptionContains
        Keyword to search in description

    .PARAMETER Status
        List of the tasks status. Example: "scheduled".

        Allowed values:
        'scheduled', 'waiting_approval', 'declined'

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Query
        Keyword to search in scheduled tasks profile name

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER ScheduledTimeBetween
        Date range for scheduled execution time

    .PARAMETER TargetScope
        IDs of target scopes of scheduled task. Example: "225494730938493804,225494730938493915".

    .PARAMETER IdContains
        Keyword to search in task ID

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'name', 'description', 'scheduledTime', 'type', 'osTypes', 'outputDestination', 'createdAt', 'targetScope', 'creator', 'status'

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER NameContains
        Keyword to search in task name

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteOpsScheduledTasks

        Returns the result of the /web/api/v2.1/remote-ops/scheduled-tasks endpoint

    .EXAMPLE
        Get-SentinelOneRemoteOpsScheduledTasks -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/remote-ops/scheduled-tasks endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneRemoteOpsScheduledTasks -AllResults

        Returns every item from the /web/api/v2.1/remote-ops/scheduled-tasks endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-ops/scheduled-tasks
        Required permissions : Remote Script Orchestration.viewScheduledTasks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsScheduledTasks.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteOpsScheduledTasks')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [Alias('scopeName__contains')]
        [string[]]$ScopeNameContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('SentinelCloud', 'Local', 'None', 'SingularityXDR')]
        [string[]]$OutputDestination,

        [Parameter(Mandatory = $false)]
        [string[]]$CreatorId,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('action', 'dataCollection', 'artifactCollection', 'forensicsProfile')]
        [string[]]$Type,

        [Parameter(Mandatory = $false)]
        [ValidateSet('linux', 'macos', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('scheduled', 'waiting_approval', 'declined')]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [Alias('scheduledTime__between')]
        [string]$ScheduledTimeBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$TargetScope,

        [Parameter(Mandatory = $false)]
        [Alias('id__contains')]
        [string[]]$IdContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'name', 'description', 'scheduledTime', 'type', 'osTypes', 'outputDestination', 'createdAt', 'targetScope', 'creator', 'status')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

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

        $ResourceUri = "/web/api/v2.1/remote-ops/scheduled-tasks"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'ScopeNameContains' = 'scopeName__contains'; 'CreatedAtBetween' = 'createdAt__between'; 'DescriptionContains' = 'description__contains'; 'ScheduledTimeBetween' = 'scheduledTime__between'; 'IdContains' = 'id__contains'; 'NameContains' = 'name__contains' }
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

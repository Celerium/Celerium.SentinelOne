function Get-SentinelOneRemoteScriptsStatus {
<#
    .SYNOPSIS
        Get Remote Scripts Tasks Status

    .DESCRIPTION
        The Get-SentinelOneRemoteScriptsStatus cmdlet invokes the GET method of the /web/api/v2.1/remote-scripts/status endpoint (Get Remote Scripts Tasks Status)

        Get remote scripts tasks using a variety of filters. Accessible via API only
        parent_task_id or parent_task_id__in query parameter is mandatory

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
        'id', 'initiatedBy', 'createdAt', 'updatedAt', 'status', 'detailedStatus', 'agentComputerName', 'parentTaskId', 'accountName', 'siteName', 'groupName', 'description'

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

    .PARAMETER CreatedAtLt
        Created at lesser than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Created at greater than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Created at lesser or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Created at greater or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLt
        Updated at lesser than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGt
        Updated at greater than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        Updated at lesser or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        Updated at greater or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER Query
        Query

    .PARAMETER Status
        Status in. Example: "created".

        Allowed values:
        'created', 'scheduled', 'pending', 'pending_user_action', 'in_progress', 'failed', 'completed', 'canceled', 'expired', 'partially_completed'

    .PARAMETER Types
        Type in

    .PARAMETER Type
        Type

    .PARAMETER ComputerNameContains
        Free-text filter by agent computer name (supports multiple values)

    .PARAMETER UuidContains
        Free-text filter by agent UUID (supports multiple values)

    .PARAMETER InitiatedByContains
        Only include tasks from specific initiating user

    .PARAMETER DetailedStatusContains
        Only include tasks with specific detailed status

    .PARAMETER DescriptionContains
        Only include tasks with specific description

    .PARAMETER ParentTaskIdIn
        List of IDs to filter by

    .PARAMETER ParentTaskId
        parent task id to fetch the status by. Example: "225494730938493804".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteScriptsStatus

        Returns the result of the /web/api/v2.1/remote-scripts/status endpoint

    .EXAMPLE
        Get-SentinelOneRemoteScriptsStatus -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/remote-scripts/status endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneRemoteScriptsStatus -AllResults

        Returns every item from the /web/api/v2.1/remote-scripts/status endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-scripts/status
        Required permissions : Task Management.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteScriptsStatus.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteScriptsStatus')]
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
        [ValidateSet('id', 'initiatedBy', 'createdAt', 'updatedAt', 'status', 'detailedStatus', 'agentComputerName', 'parentTaskId', 'accountName', 'siteName', 'groupName', 'description')]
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
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lt')]
        [string]$UpdatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gt')]
        [string]$UpdatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lte')]
        [string]$UpdatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gte')]
        [string]$UpdatedAtGte,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('created', 'scheduled', 'pending', 'pending_user_action', 'in_progress', 'failed', 'completed', 'canceled', 'expired', 'partially_completed')]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [string[]]$Types,

        [Parameter(Mandatory = $false)]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [Alias('computerName__contains')]
        [string[]]$ComputerNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('uuid__contains')]
        [string[]]$UuidContains,

        [Parameter(Mandatory = $false)]
        [Alias('initiatedBy__contains')]
        [string[]]$InitiatedByContains,

        [Parameter(Mandatory = $false)]
        [Alias('detailedStatus__contains')]
        [string[]]$DetailedStatusContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [Alias('parentTaskId__in')]
        [string[]]$ParentTaskIdIn,

        [Parameter(Mandatory = $false)]
        [string]$ParentTaskId,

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

        $ResourceUri = "/web/api/v2.1/remote-scripts/status"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGte' = 'createdAt__gte'; 'UpdatedAtLt' = 'updatedAt__lt'; 'UpdatedAtGt' = 'updatedAt__gt'; 'UpdatedAtLte' = 'updatedAt__lte'; 'UpdatedAtGte' = 'updatedAt__gte'; 'ComputerNameContains' = 'computerName__contains'; 'UuidContains' = 'uuid__contains'; 'InitiatedByContains' = 'initiatedBy__contains'; 'DetailedStatusContains' = 'detailedStatus__contains'; 'DescriptionContains' = 'description__contains'; 'ParentTaskIdIn' = 'parentTaskId__in' }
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

function Get-SentinelOneGroups {
<#
    .SYNOPSIS
        Get Groups / Get Group by ID

    .DESCRIPTION
        Parameter set [ List ] - The Get-SentinelOneGroups cmdlet invokes the GET method of the /web/api/v2.1/groups endpoint (Get Groups)

        Get data of groups that match the filter. Best practice: use as narrow a filter as you can. The data can be quite long for many groups. The response returns the ID of each group, which you can use in other commands.

        Parameter set [ ById ] - The Get-SentinelOneGroups cmdlet invokes the GET method of the /web/api/v2.1/groups/{group_id} endpoint (Get Group by ID)

        Get data of a given Group. To get a Group ID, run "groups". This command responds with the ID of the Site of the Group, Group name, type (dynamic or static), and similar data. Your username must permissions for the Site.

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
        'id', 'name', 'type', 'rank', 'siteId', 'createdAt', 'updatedAt', 'description'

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

    .PARAMETER Type
        Group type. Example: "static".

        Allowed values:
        'static', 'dynamic', 'pinned'

    .PARAMETER Types
        A list of Group types. Example: "static".

        Allowed values:
        'static', 'dynamic', 'pinned'

    .PARAMETER Query
        Free text search on fields name, description

    .PARAMETER Id
        Id. Example: "225494730938493804".

    .PARAMETER Name
        Name

    .PARAMETER Description
        The description for the Group

    .PARAMETER Rank
        The rank sets the priority of a dynamic group over others. Example: "1".

    .PARAMETER IsDefault
        Is this the default group?

    .PARAMETER UpdatedAtLt
        Updated at lesser than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGt
        Updated at greater than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        Updated at lesser or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        Updated at greater or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER RegistrationToken
        Registration token. Example: "eyJ1cmwiOiAiaHR0cHM6Ly9jb25zb2xlLnNlbnRpbmVsb25lLm5ldCIsICJzaXRlX2tleSI6ICIwNzhkYjliMWUyOTA1Y2NhIn0=".

    .PARAMETER GroupId
        Group ID. Example: "225494730938493804".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneGroups

        Returns the result of the /web/api/v2.1/groups endpoint

    .EXAMPLE
        Get-SentinelOneGroups -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/groups endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneGroups -AllResults

        Returns every item from the /web/api/v2.1/groups endpoint by following the pagination cursor

    .EXAMPLE
        Get-SentinelOneGroups -GroupId '1234567890'

        Returns the result of the /web/api/v2.1/groups/{group_id} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/groups
        Endpoint : GET /web/api/v2.1/groups/{group_id}
        Required permissions : Groups.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Groups/Get-SentinelOneGroups.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-S1Groups', 'Get-SentinelOneGroupsById', 'Get-S1GroupsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('group_id')]
        [ValidateNotNullOrEmpty()]
        [string]$GroupId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Cursor,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('id', 'name', 'type', 'rank', 'siteId', 'createdAt', 'updatedAt', 'description')]
        [string]$SortBy,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('static', 'dynamic', 'pinned')]
        [string]$Type,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('static', 'dynamic', 'pinned')]
        [string[]]$Types,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Query,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Id,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Name,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Description,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [int64]$Rank,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$IsDefault,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('updatedAt__lt')]
        [string]$UpdatedAtLt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('updatedAt__gt')]
        [string]$UpdatedAtGt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('updatedAt__lte')]
        [string]$UpdatedAtLte,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('updatedAt__gte')]
        [string]$UpdatedAtGte,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$RegistrationToken,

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
                $ResourceUri = "/web/api/v2.1/groups/$([System.Uri]::EscapeDataString($GroupId))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'GroupId'
            }
            default {
                $ResourceUri = "/web/api/v2.1/groups"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'UpdatedAtLt' = 'updatedAt__lt'; 'UpdatedAtGt' = 'updatedAt__gt'; 'UpdatedAtLte' = 'updatedAt__lte'; 'UpdatedAtGte' = 'updatedAt__gte' }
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

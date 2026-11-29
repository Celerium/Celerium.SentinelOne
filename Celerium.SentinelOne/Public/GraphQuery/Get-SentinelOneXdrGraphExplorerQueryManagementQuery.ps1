function Get-SentinelOneXdrGraphExplorerQueryManagementQuery {
<#
    .SYNOPSIS
        Get graph query list

    .DESCRIPTION
        The Get-SentinelOneXdrGraphExplorerQueryManagementQuery cmdlet invokes the GET method of the /web/api/v2.1/xdr/graph-explorer/query/management/query endpoint (Get graph query list)

        Get graph query list

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor".

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER SortOrder
        Sort direction

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Limit
        Limit number of returned items (1-1000)

        Default value: 10

    .PARAMETER Version
        Version

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER QueryType
        Query type

        Allowed values:
        'saved', 'shared', 'suggested'

    .PARAMETER NameContains
        Free-text search filter by query name

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items.

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER SortBy
        The column to sort the results by.

        Allowed values:
        'name'

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryManagementQuery

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/management/query endpoint

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryManagementQuery -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/management/query endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryManagementQuery -AllResults

        Returns every item from the /web/api/v2.1/xdr/graph-explorer/query/management/query endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/graph-explorer/query/management/query
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrGraphExplorerQueryManagementQuery.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrGraphExplorerQueryManagementQuery')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Version,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [ValidateSet('saved', 'shared', 'suggested')]
        [string]$QueryType,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string]$NameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('name')]
        [string]$SortBy,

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

        $ResourceUri = "/web/api/v2.1/xdr/graph-explorer/query/management/query"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'NameContains' = 'name__contains' }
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

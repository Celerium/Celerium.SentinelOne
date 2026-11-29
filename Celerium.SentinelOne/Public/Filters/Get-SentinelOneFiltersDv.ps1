function Get-SentinelOneFiltersDv {
<#
    .SYNOPSIS
        [DEPRECATED] Get Deep Visibility Filters

    .DESCRIPTION
        The Get-SentinelOneFiltersDv cmdlet invokes the GET method of the /web/api/v2.1/filters/dv endpoint ([DEPRECATED] Get Deep Visibility Filters)

        Get saved Deep Visibility queries with full data. See Save Deep Visibility Filters.The response includes the ID of the filter, which you can use in other commands.

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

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
        'id', 'name', 'createdAt', 'updatedAt'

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

    .PARAMETER Query
        Text query for filter's name. Example: "MyFilter".

    .PARAMETER IncludeGlobal
        [DEPRECATED] Return global filters even when specific sites are selected

        Default value: False

    .PARAMETER IncludeParents
        Return filters from parent scope levels (Default: false)

        Default value: False

    .PARAMETER IncludeChildren
        Return filters from children scope levels (Default: false)

        Default value: False

    .PARAMETER Ids
        A list of Filter IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneFiltersDv

        Returns the result of the /web/api/v2.1/filters/dv endpoint

    .EXAMPLE
        Get-SentinelOneFiltersDv -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/filters/dv endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneFiltersDv -AllResults

        Returns every item from the /web/api/v2.1/filters/dv endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/filters/dv
        Required permissions : Deep Visibility.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Filters/Get-SentinelOneFiltersDv.html
#>

    [CmdletBinding()]
    [Alias('Get-S1FiltersDv')]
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
        [ValidateSet('id', 'name', 'createdAt', 'updatedAt')]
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
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeGlobal,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeParents,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeChildren,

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

        $ResourceUri = "/web/api/v2.1/filters/dv"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters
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

function Get-SentinelOneXdrPrivateFiltersEnriched {
<#
    .SYNOPSIS
        Filters with Metadata

    .DESCRIPTION
        The Get-SentinelOneXdrPrivateFiltersEnriched cmdlet invokes the GET method of the /web/api/v2.1/xdr/private/filters/enriched endpoint (Filters with Metadata)

        Get a list of saved endpoint filters, with enriched data. One of the fields in the response is the ID of each filter, which you will need in other commands.

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor".

    .PARAMETER SortOrder
        Sort direction

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Query
        Text query for filter's name

    .PARAMETER Limit
        Limit number of returned items (1-1000)

        Default value: 10

    .PARAMETER IncludeChildren
        Return filters from children scope levels (Default: false)

        Default value: False

    .PARAMETER Ids
        A list of Filter IDs

    .PARAMETER IncludeParents
        Return filters from parent scope levels (Default: false)

        Default value: False

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items.

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER SortBy
        The column to sort the results by.

        Allowed values:
        'id', 'name', 'createdAt', 'updatedAt'

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrPrivateFiltersEnriched

        Returns the result of the /web/api/v2.1/xdr/private/filters/enriched endpoint

    .EXAMPLE
        Get-SentinelOneXdrPrivateFiltersEnriched -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/xdr/private/filters/enriched endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneXdrPrivateFiltersEnriched -AllResults

        Returns every item from the /web/api/v2.1/xdr/private/filters/enriched endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/private/filters/enriched
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Filters/Get-SentinelOneXdrPrivateFiltersEnriched.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrPrivateFiltersEnriched')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeChildren,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeParents,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'name', 'createdAt', 'updatedAt')]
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

        $ResourceUri = "/web/api/v2.1/xdr/private/filters/enriched"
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

function Get-SentinelOneCloudnativeCloudRoguesExport {
<#
    .SYNOPSIS
        Export cloud rogue resources to csv (default) or json

    .DESCRIPTION
        The Get-SentinelOneCloudnativeCloudRoguesExport cmdlet invokes the GET method of the /web/api/v2.1/cloudnative/cloud-rogues/export endpoint (Export cloud rogue resources to csv (default) or json)

        Returns the results for given cloud rogues filter in a csv (default) or json format

    .PARAMETER CloudProviderAccountName
        Filter by cloud account (supports multiple values)

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'createdTime'

    .PARAMETER NameContains
        Free-text filter by resource name (supports multiple values)

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER VirtualNetworkIdContains
        Free-text filter by network id (supports multiple values)

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER CloudProviderName
        Filter by cloud provider name (supports multiple values)

    .PARAMETER Region
        Filter by region (supports multiple values)

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER ImageIdContains
        Free-text filter by image (supports multiple values)

    .PARAMETER OsTypes
        Included OS types

    .PARAMETER RegionContains
        Free-text filter by region (supports multiple values)

    .PARAMETER ConcatenatedTagsContains
        Free-text filter by tags (supports multiple values)

    .PARAMETER IdContains
        Free-text filter by id (supports multiple values)

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER CloudProviderAccountIdContains
        Free-text filter by cloud account id (supports multiple values)

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER ExportFormat
        Export format. Example: "csv".

        Allowed values:
        'csv', 'json'

    .PARAMETER CloudProviderAccountNameContains
        Free-text filter by cloud account (supports multiple values)

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCloudnativeCloudRoguesExport

        Returns the result of the /web/api/v2.1/cloudnative/cloud-rogues/export endpoint

    .EXAMPLE
        Get-SentinelOneCloudnativeCloudRoguesExport -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/cloudnative/cloud-rogues/export endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneCloudnativeCloudRoguesExport -AllResults

        Returns every item from the /web/api/v2.1/cloudnative/cloud-rogues/export endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/cloudnative/cloud-rogues/export
        Required permissions : cloudRogues.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Cloud/Get-SentinelOneCloudnativeCloudRoguesExport.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CloudnativeCloudRoguesExport')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$CloudProviderAccountName,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'createdTime')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [Alias('virtualNetworkId__contains')]
        [string[]]$VirtualNetworkIdContains,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudProviderName,

        [Parameter(Mandatory = $false)]
        [string[]]$Region,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [Alias('imageId__contains')]
        [string[]]$ImageIdContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [Alias('region__contains')]
        [string[]]$RegionContains,

        [Parameter(Mandatory = $false)]
        [Alias('concatenatedTags__contains')]
        [string[]]$ConcatenatedTagsContains,

        [Parameter(Mandatory = $false)]
        [Alias('id__contains')]
        [string[]]$IdContains,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderAccountId__contains')]
        [string[]]$CloudProviderAccountIdContains,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [ValidateSet('csv', 'json')]
        [string]$ExportFormat,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderAccountName__contains')]
        [string[]]$CloudProviderAccountNameContains,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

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

        $ResourceUri = "/web/api/v2.1/cloudnative/cloud-rogues/export"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'NameContains' = 'name__contains'; 'VirtualNetworkIdContains' = 'virtualNetworkId__contains'; 'ImageIdContains' = 'imageId__contains'; 'RegionContains' = 'region__contains'; 'ConcatenatedTagsContains' = 'concatenatedTags__contains'; 'IdContains' = 'id__contains'; 'CloudProviderAccountIdContains' = 'cloudProviderAccountId__contains'; 'CloudProviderAccountNameContains' = 'cloudProviderAccountName__contains' }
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

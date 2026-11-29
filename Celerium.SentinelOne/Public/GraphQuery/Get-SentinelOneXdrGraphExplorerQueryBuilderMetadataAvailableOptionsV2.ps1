function Get-SentinelOneXdrGraphExplorerQueryBuilderMetadataAvailableOptionsV2 {
<#
    .SYNOPSIS
        Get Query Builder metadata For Requested Resource Types

    .DESCRIPTION
        The Get-SentinelOneXdrGraphExplorerQueryBuilderMetadataAvailableOptionsV2 cmdlet invokes the GET method of the /web/api/v2.1/xdr/graph-explorer/query/builder/metadata/available-options/v2 endpoint (Get Query Builder metadata For Requested Resource Types)

        Get query builder metadata for requested cloud asset types

    .PARAMETER Ids
        List of asset type ids

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Version
        Version

    .PARAMETER SubCategoriesIds
        List of subCategory ids

    .PARAMETER CategoryIds
        List of category ids

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryBuilderMetadataAvailableOptionsV2

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/builder/metadata/available-options/v2 endpoint

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryBuilderMetadataAvailableOptionsV2 -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/builder/metadata/available-options/v2 endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/graph-explorer/query/builder/metadata/available-options/v2
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrGraphExplorerQueryBuilderMetadataAvailableOptionsV2.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrGraphExplorerQueryBuilderMetadataAvailableOptionsV2')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Version,

        [Parameter(Mandatory = $false)]
        [string[]]$SubCategoriesIds,

        [Parameter(Mandatory = $false)]
        [string[]]$CategoryIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/xdr/graph-explorer/query/builder/metadata/available-options/v2"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

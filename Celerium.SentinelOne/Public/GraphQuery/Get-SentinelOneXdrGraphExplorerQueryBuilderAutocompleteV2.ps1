function Get-SentinelOneXdrGraphExplorerQueryBuilderAutocompleteV2 {
<#
    .SYNOPSIS
        Auto Complete

    .DESCRIPTION
        The Get-SentinelOneXdrGraphExplorerQueryBuilderAutocompleteV2 cmdlet invokes the GET method of the /web/api/v2.1/xdr/graph-explorer/query/builder/autocomplete/v2 endpoint (Auto Complete)

        Use this command to get values for other fields. When you send this command with input text and a field name, it returns auto-complete suggestions for the field.

    .PARAMETER Key
        Search field key

    .PARAMETER Ids
        List of asset type ids

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Text
        Search term text

    .PARAMETER Version
        Version

    .PARAMETER Limit
        Limit number of returned items

    .PARAMETER SubCategoriesIds
        List of subCategory ids

    .PARAMETER CategoryIds
        List of category ids

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryBuilderAutocompleteV2 -Key 'Example'

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/builder/autocomplete/v2 endpoint

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryBuilderAutocompleteV2 -Key 'Example' -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/builder/autocomplete/v2 endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/graph-explorer/query/builder/autocomplete/v2
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrGraphExplorerQueryBuilderAutocompleteV2.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrGraphExplorerQueryBuilderAutocompleteV2')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Key,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Text,

        [Parameter(Mandatory = $false)]
        [string]$Version,

        [Parameter(Mandatory = $false)]
        [int64]$Limit,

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

        $ResourceUri = "/web/api/v2.1/xdr/graph-explorer/query/builder/autocomplete/v2"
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

function Get-SentinelOneSingularityMarketplaceApplicationsCatalog {
<#
    .SYNOPSIS
        Get Applications Catalog

    .DESCRIPTION
        The Get-SentinelOneSingularityMarketplaceApplicationsCatalog cmdlet invokes the GET method of the /web/api/v2.1/singularity-marketplace/applications-catalog endpoint (Get Applications Catalog)

        Get the Marketplace Application Catalog.

    .PARAMETER Id
        Filter results by application catalog id. Example: "225494730938493804,225494730938493915".

    .PARAMETER CategoryContains
        Free-text filter by catalog application category (supports multiple values). Example: "Service Pack 1".

    .PARAMETER NameContains
        Free-text filter by catalog application name (supports multiple values). Example: "Service Pack 1".

    .PARAMETER DescriptionContains
        Free-text filter by catalog application description (supports multiple values). Example: "Service Pack 1".

    .PARAMETER Query
        Free-text filter to match name, description or category.

    .PARAMETER CategoryIds
        Filter results by application catalog category id. Example: "225494730938493804,225494730938493915".

    .PARAMETER Cursor
        Cursor position returned by the last request.

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

    .PARAMETER SortOrder
        Sort direction (asc/desc). Example: "asc".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSingularityMarketplaceApplicationsCatalog

        Returns the result of the /web/api/v2.1/singularity-marketplace/applications-catalog endpoint

    .EXAMPLE
        Get-SentinelOneSingularityMarketplaceApplicationsCatalog -Limit 10

        Returns the result of the /web/api/v2.1/singularity-marketplace/applications-catalog endpoint limited to the defined number of items

    .EXAMPLE
        Get-SentinelOneSingularityMarketplaceApplicationsCatalog -AllResults

        Returns every item from the /web/api/v2.1/singularity-marketplace/applications-catalog endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/singularity-marketplace/applications-catalog
        Required permissions : Singularity Marketplace.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsCatalog.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SingularityMarketplaceApplicationsCatalog')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [Alias('category__contains')]
        [string]$CategoryContains,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string]$CategoryIds,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [string]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [string]$SortOrder,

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

        $ResourceUri = "/web/api/v2.1/singularity-marketplace/applications-catalog"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CategoryContains' = 'category__contains'; 'NameContains' = 'name__contains'; 'DescriptionContains' = 'description__contains' }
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

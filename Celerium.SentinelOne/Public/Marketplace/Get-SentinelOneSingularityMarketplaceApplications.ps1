function Get-SentinelOneSingularityMarketplaceApplications {
<#
    .SYNOPSIS
        Get Installed Applications

    .DESCRIPTION
        The Get-SentinelOneSingularityMarketplaceApplications cmdlet invokes the GET method of the /web/api/v2.1/singularity-marketplace/applications endpoint (Get Installed Applications)

        Get the installed Marketplace applications for a scope specified.

    .PARAMETER ApplicationCatalogId
        Filter results by application catalog id. Example: "225494730938493804,225494730938493915".

    .PARAMETER Id
        A list of applications IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER NameContains
        Free-text filter by application name (supports multiple values). Example: "Service Pack 1".

    .PARAMETER CreatorContains
        Free-text filter by application creator (supports multiple values). Example: "Service Pack 1".

    .PARAMETER Query
        Free-text filter to match name or creator.

    .PARAMETER AccountIds
        Filter results by account id. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        Filter results by site id. Example: "225494730938493804,225494730938493915".

    .PARAMETER Cursor
        Cursor position returned by the last request.

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

    .PARAMETER CountOnly
        If true, only the number of items will be returned.

    .PARAMETER DisablePagination
        If true, pagination will be disabled.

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
        Get-SentinelOneSingularityMarketplaceApplications

        Returns the result of the /web/api/v2.1/singularity-marketplace/applications endpoint

    .EXAMPLE
        Get-SentinelOneSingularityMarketplaceApplications -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/singularity-marketplace/applications endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneSingularityMarketplaceApplications -AllResults

        Returns every item from the /web/api/v2.1/singularity-marketplace/applications endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/singularity-marketplace/applications
        Required permissions : Singularity Marketplace.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplications.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SingularityMarketplaceApplications')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$ApplicationCatalogId,

        [Parameter(Mandatory = $false)]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('creator__contains')]
        [string]$CreatorContains,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [string]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$CountOnly,

        [Parameter(Mandatory = $false)]
        [string]$DisablePagination,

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

        $ResourceUri = "/web/api/v2.1/singularity-marketplace/applications"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'NameContains' = 'name__contains'; 'CreatorContains' = 'creator__contains' }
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

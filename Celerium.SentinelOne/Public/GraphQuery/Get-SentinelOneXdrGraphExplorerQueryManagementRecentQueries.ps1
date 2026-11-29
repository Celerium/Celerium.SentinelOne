function Get-SentinelOneXdrGraphExplorerQueryManagementRecentQueries {
<#
    .SYNOPSIS
        Get graph recent query list

    .DESCRIPTION
        The Get-SentinelOneXdrGraphExplorerQueryManagementRecentQueries cmdlet invokes the GET method of the /web/api/v2.1/xdr/graph-explorer/query/management/recent-queries endpoint (Get graph recent query list)

        Get graph recent query list

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Limit
        Limit number of returned items

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryManagementRecentQueries

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/management/recent-queries endpoint

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryManagementRecentQueries -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/management/recent-queries endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/graph-explorer/query/management/recent-queries
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrGraphExplorerQueryManagementRecentQueries.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrGraphExplorerQueryManagementRecentQueries')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/xdr/graph-explorer/query/management/recent-queries"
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

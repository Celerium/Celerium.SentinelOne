function Get-SentinelOneXdrGraphExplorerQueryManagementQueryTypeCounts {
<#
    .SYNOPSIS
        Get graph query counts by type

    .DESCRIPTION
        The Get-SentinelOneXdrGraphExplorerQueryManagementQueryTypeCounts cmdlet invokes the GET method of the /web/api/v2.1/xdr/graph-explorer/query/management/query/type-counts endpoint (Get graph query counts by type)

        Get graph query counts by type

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryManagementQueryTypeCounts

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/management/query/type-counts endpoint

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryManagementQueryTypeCounts -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/management/query/type-counts endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/graph-explorer/query/management/query/type-counts
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrGraphExplorerQueryManagementQueryTypeCounts.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrGraphExplorerQueryManagementQueryTypeCounts')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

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

        $ResourceUri = "/web/api/v2.1/xdr/graph-explorer/query/management/query/type-counts"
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

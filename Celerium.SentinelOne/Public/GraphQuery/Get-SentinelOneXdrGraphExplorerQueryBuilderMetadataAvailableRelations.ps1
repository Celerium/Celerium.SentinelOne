function Get-SentinelOneXdrGraphExplorerQueryBuilderMetadataAvailableRelations {
<#
    .SYNOPSIS
        Get the available relations

    .DESCRIPTION
        The Get-SentinelOneXdrGraphExplorerQueryBuilderMetadataAvailableRelations cmdlet invokes the GET method of the /web/api/v2.1/xdr/graph-explorer/query/builder/metadata/available-relations endpoint (Get the available relations)

        Get the available relations

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryBuilderMetadataAvailableRelations

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/builder/metadata/available-relations endpoint

    .EXAMPLE
        Get-SentinelOneXdrGraphExplorerQueryBuilderMetadataAvailableRelations -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/builder/metadata/available-relations endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/graph-explorer/query/builder/metadata/available-relations
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrGraphExplorerQueryBuilderMetadataAvailableRelations.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrGraphExplorerQueryBuilderMetadataAvailableRelations')]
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

        $ResourceUri = "/web/api/v2.1/xdr/graph-explorer/query/builder/metadata/available-relations"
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

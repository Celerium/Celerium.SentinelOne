function Set-SentinelOneXdrGraphExplorerQueryExplorerV2 {
<#
    .SYNOPSIS
        Query the graph based on query builder filters

    .DESCRIPTION
        The Set-SentinelOneXdrGraphExplorerQueryExplorerV2 cmdlet invokes the POST method of the /web/api/v2.1/xdr/graph-explorer/query/explorer/v2 endpoint (Query the graph based on query builder filters)

        Query the graph

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Mock
        Mock

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Limit
        Limit

    .PARAMETER ContinuationToken
        Continuation token

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - name (string) - Name
        - search (object)
            Properties: children, entityType, id, op, parentId, value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrGraphExplorerQueryExplorerV2 -WhatIf

        Shows the POST request to the /web/api/v2.1/xdr/graph-explorer/query/explorer/v2 endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/xdr/graph-explorer/query/explorer/v2
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Graph/Set-SentinelOneXdrGraphExplorerQueryExplorerV2.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrGraphExplorerQueryExplorerV2')]
    param (
        [Parameter(Mandatory = $false)]
        [bool]$Mock,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$ContinuationToken,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/xdr/graph-explorer/query/explorer/v2"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

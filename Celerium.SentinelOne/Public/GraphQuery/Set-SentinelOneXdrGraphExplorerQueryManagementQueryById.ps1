function Set-SentinelOneXdrGraphExplorerQueryManagementQueryById {
<#
    .SYNOPSIS
        Update graph query

    .DESCRIPTION
        The Set-SentinelOneXdrGraphExplorerQueryManagementQueryById cmdlet invokes the PUT method of the /web/api/v2.1/xdr/graph-explorer/query/management/query/{query_id} endpoint (Update graph query)

        Update graph query

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER QueryId
        Query ID

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - name (string) - Name
        - query (string) - Query
        - queryDescription (string) - Query description
        - shared (boolean) - Shared

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrGraphExplorerQueryManagementQueryById -QueryId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/xdr/graph-explorer/query/management/query/{query_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/xdr/graph-explorer/query/management/query/{query_id}
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Set-SentinelOneXdrGraphExplorerQueryManagementQueryById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrGraphExplorerQueryManagementQueryById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'query_id')]
        [ValidateNotNullOrEmpty()]
        [string]$QueryId,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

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

        $ResourceUri = "/web/api/v2.1/xdr/graph-explorer/query/management/query/$([System.Uri]::EscapeDataString($QueryId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'QueryId', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

function Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById {
<#
    .SYNOPSIS
        Delete graph query

    .DESCRIPTION
        The Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById cmdlet invokes the DELETE method of the /web/api/v2.1/xdr/graph-explorer/query/management/query/{query_id} endpoint (Delete graph query)

        Delete graph query

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER QueryId
        Query ID

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById -QueryId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/xdr/graph-explorer/query/management/query/{query_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/xdr/graph-explorer/query/management/query/{query_id}
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1XdrGraphExplorerQueryManagementQueryById')]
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
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/xdr/graph-explorer/query/management/query/$([System.Uri]::EscapeDataString($QueryId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'QueryId'

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

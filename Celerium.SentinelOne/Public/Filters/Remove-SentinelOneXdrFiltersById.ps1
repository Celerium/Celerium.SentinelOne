function Remove-SentinelOneXdrFiltersById {
<#
    .SYNOPSIS
        Delete Filter

    .DESCRIPTION
        The Remove-SentinelOneXdrFiltersById cmdlet invokes the DELETE method of the /web/api/v2.1/xdr/filters/{filter_id} endpoint (Delete Filter)

        Delete a saved filter.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER FilterId
        Filter ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneXdrFiltersById -FilterId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/xdr/filters/{filter_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/xdr/filters/{filter_id}
        Required permissions : XDR Inventory.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Filters/Remove-SentinelOneXdrFiltersById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1XdrFiltersById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'filter_id')]
        [ValidateNotNullOrEmpty()]
        [string]$FilterId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/xdr/filters/$([System.Uri]::EscapeDataString($FilterId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'FilterId'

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

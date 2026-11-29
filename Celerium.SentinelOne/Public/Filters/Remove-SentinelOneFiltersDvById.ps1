function Remove-SentinelOneFiltersDvById {
<#
    .SYNOPSIS
        [DEPRECATED] Delete Deep Visibility Filter

    .DESCRIPTION
        The Remove-SentinelOneFiltersDvById cmdlet invokes the DELETE method of the /web/api/v2.1/filters/dv/{filter_id} endpoint ([DEPRECATED] Delete Deep Visibility Filter)

        Delete a saved Deep Visibility query.

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER FilterId
        Filter ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneFiltersDvById -FilterId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/filters/dv/{filter_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/filters/dv/{filter_id}
        Required permissions : Deep Visibility.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Filters/Remove-SentinelOneFiltersDvById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1FiltersDvById')]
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

        $ResourceUri = "/web/api/v2.1/filters/dv/$([System.Uri]::EscapeDataString($FilterId))"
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

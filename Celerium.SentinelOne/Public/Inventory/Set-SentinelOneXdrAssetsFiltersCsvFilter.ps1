function Set-SentinelOneXdrAssetsFiltersCsvFilter {
<#
    .SYNOPSIS
        Upload CSV file

    .DESCRIPTION
        The Set-SentinelOneXdrAssetsFiltersCsvFilter cmdlet invokes the POST method of the /web/api/v2.1/xdr/assets/filters/csv-filter endpoint (Upload CSV file)

        Upload CSV file

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrAssetsFiltersCsvFilter -WhatIf

        Shows the POST request to the /web/api/v2.1/xdr/assets/filters/csv-filter endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/xdr/assets/filters/csv-filter
        The multipart/form-data body of this endpoint is not supported by this function
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Set-SentinelOneXdrAssetsFiltersCsvFilter.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrAssetsFiltersCsvFilter')]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/xdr/assets/filters/csv-filter"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

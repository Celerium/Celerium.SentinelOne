function Set-SentinelOneCloudFunnelEstimator {
<#
    .SYNOPSIS
        Create Estimator ID

    .DESCRIPTION
        The Set-SentinelOneCloudFunnelEstimator cmdlet invokes the POST method of the /web/api/v2.1/cloud-funnel/estimator endpoint (Create Estimator ID)

        Create estimator ID. This is needed to run the API "Get Estimate Size Of Events".

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: accountIds, desiredFields, query, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneCloudFunnelEstimator -WhatIf

        Shows the POST request to the /web/api/v2.1/cloud-funnel/estimator endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/cloud-funnel/estimator
        Required permissions : Cloud Funnel.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Cloud/Set-SentinelOneCloudFunnelEstimator.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1CloudFunnelEstimator')]
    param (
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

        $ResourceUri = "/web/api/v2.1/cloud-funnel/estimator"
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

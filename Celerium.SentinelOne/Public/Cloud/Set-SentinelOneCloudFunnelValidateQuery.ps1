function Set-SentinelOneCloudFunnelValidateQuery {
<#
    .SYNOPSIS
        Validate Query

    .DESCRIPTION
        The Set-SentinelOneCloudFunnelValidateQuery cmdlet invokes the POST method of the /web/api/v2.1/cloud-funnel/validate-query endpoint (Validate Query)

        Verifies that a query is valid before using it as filterfor a Cloud Funnel onboarding

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: query

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneCloudFunnelValidateQuery -WhatIf

        Shows the POST request to the /web/api/v2.1/cloud-funnel/validate-query endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/cloud-funnel/validate-query
        Required permissions : Cloud Funnel.create, Cloud Funnel.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Cloud/Set-SentinelOneCloudFunnelValidateQuery.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1CloudFunnelValidateQuery')]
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

        $ResourceUri = "/web/api/v2.1/cloud-funnel/validate-query"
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

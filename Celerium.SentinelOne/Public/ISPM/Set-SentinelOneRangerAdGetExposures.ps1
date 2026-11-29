function Set-SentinelOneRangerAdGetExposures {
<#
    .SYNOPSIS
        Get Exposures

    .DESCRIPTION
        The Set-SentinelOneRangerAdGetExposures cmdlet invokes the POST method of the /web/api/v2.1/ranger-ad/get-exposures endpoint (Get Exposures)

        Use the below Cloud API to get all the exposures based on the selected filters

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER AccountIds
        List of account IDs separated by comma

    .PARAMETER SiteIds
        List of site IDs separated by comma

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filtering criteria for exposures
            Properties: detectionName, detectionStatus, domainName, forestName, severity, source

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRangerAdGetExposures -WhatIf

        Shows the POST request to the /web/api/v2.1/ranger-ad/get-exposures endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/ranger-ad/get-exposures
        Required permissions : AD Exposures.View

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ISPM/Set-SentinelOneRangerAdGetExposures.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RangerAdGetExposures')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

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

        $ResourceUri = "/web/api/v2.1/ranger-ad/get-exposures"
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

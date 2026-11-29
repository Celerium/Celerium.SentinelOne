function Set-SentinelOneRangerAdSetSkippedExposures {
<#
    .SYNOPSIS
        Set Skipped Exposures

    .DESCRIPTION
        The Set-SentinelOneRangerAdSetSkippedExposures cmdlet invokes the POST method of the /web/api/v2.1/ranger-ad/set-skipped-exposures endpoint (Set Skipped Exposures)

        Use the below Cloud API to set the list of exposures to be skipped

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER SiteIds
        List of site IDs separated by comma

    .PARAMETER AccountIds
        List of account IDs separated by comma

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filtering criteria for exposures to mark as skipped
            Properties: detectionName, domainName, forestName

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRangerAdSetSkippedExposures -WhatIf

        Shows the POST request to the /web/api/v2.1/ranger-ad/set-skipped-exposures endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/ranger-ad/set-skipped-exposures
        Required permissions : AD Exposure Exclusions.Edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ISPM/Set-SentinelOneRangerAdSetSkippedExposures.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RangerAdSetSkippedExposures')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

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

        $ResourceUri = "/web/api/v2.1/ranger-ad/set-skipped-exposures"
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

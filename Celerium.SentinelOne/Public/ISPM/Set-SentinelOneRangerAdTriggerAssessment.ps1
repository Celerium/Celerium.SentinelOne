function Set-SentinelOneRangerAdTriggerAssessment {
<#
    .SYNOPSIS
        Trigger Assessment

    .DESCRIPTION
        The Set-SentinelOneRangerAdTriggerAssessment cmdlet invokes the POST method of the /web/api/v2.1/ranger-ad/trigger-assessment endpoint (Trigger Assessment)

        Use the below Cloud API to trigger ADAssessment

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER SiteIds
        List of site IDs separated by comma

    .PARAMETER AccountIds
        List of account IDs separated by comma

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Assessment trigger configuration
            Properties: domainName, exposureList, isFullScan, scanSource

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRangerAdTriggerAssessment -WhatIf

        Shows the POST request to the /web/api/v2.1/ranger-ad/trigger-assessment endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/ranger-ad/trigger-assessment
        Required permissions : AD Exposures.Trigger Assessment

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ISPM/Set-SentinelOneRangerAdTriggerAssessment.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RangerAdTriggerAssessment')]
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

        $ResourceUri = "/web/api/v2.1/ranger-ad/trigger-assessment"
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

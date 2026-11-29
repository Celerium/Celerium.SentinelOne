function Get-SentinelOneCloudFunnelOnboarding {
<#
    .SYNOPSIS
        Get cloud funnel rule

    .DESCRIPTION
        The Get-SentinelOneCloudFunnelOnboarding cmdlet invokes the GET method of the /web/api/v2.1/cloud-funnel/onboarding endpoint (Get cloud funnel rule)

        Gets cloud funnel onboarding rule details

    .PARAMETER AccountId
        Account id. Example: "225494730938493804".

    .PARAMETER SiteId
        Site id. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCloudFunnelOnboarding

        Returns the result of the /web/api/v2.1/cloud-funnel/onboarding endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/cloud-funnel/onboarding
        Required permissions : Cloud Funnel.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Cloud/Get-SentinelOneCloudFunnelOnboarding.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CloudFunnelOnboarding')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$AccountId,

        [Parameter(Mandatory = $false)]
        [string]$SiteId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/cloud-funnel/onboarding"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

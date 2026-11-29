function Get-SentinelOneIdentityAdserviceAvailableFeatures {
<#
    .SYNOPSIS
        Get available features

    .DESCRIPTION
        The Get-SentinelOneIdentityAdserviceAvailableFeatures cmdlet invokes the GET method of the /web/api/v2.1/identity/adservice/api/availableFeatures endpoint (Get available features)

        Retrieve list of available AD features

    .PARAMETER AccountIds
        List of account IDs separated by comma

    .PARAMETER SiteIds
        List of site IDs separated by comma

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneIdentityAdserviceAvailableFeatures

        Returns the result of the /web/api/v2.1/identity/adservice/api/availableFeatures endpoint

    .EXAMPLE
        Get-SentinelOneIdentityAdserviceAvailableFeatures -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/identity/adservice/api/availableFeatures endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/adservice/api/availableFeatures
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityAdserviceAvailableFeatures.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityAdserviceAvailableFeatures')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/identity/adservice/api/availableFeatures"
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

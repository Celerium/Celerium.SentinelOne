function Get-SentinelOneIdentityAdserviceAdDomains {
<#
    .SYNOPSIS
        Get AD domains

    .DESCRIPTION
        The Get-SentinelOneIdentityAdserviceAdDomains cmdlet invokes the GET method of the /web/api/v2.1/identity/adservice/api/getAdDomains endpoint (Get AD domains)

        Retrieve AD domain information

    .PARAMETER AccountIds
        List of account IDs separated by comma

    .PARAMETER SiteIds
        List of site IDs separated by comma

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneIdentityAdserviceAdDomains

        Returns the result of the /web/api/v2.1/identity/adservice/api/getAdDomains endpoint

    .EXAMPLE
        Get-SentinelOneIdentityAdserviceAdDomains -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/identity/adservice/api/getAdDomains endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/adservice/api/getAdDomains
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityAdserviceAdDomains.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityAdserviceAdDomains')]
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

        $ResourceUri = "/web/api/v2.1/identity/adservice/api/getAdDomains"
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

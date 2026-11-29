function Get-SentinelOneSystemInfo {
<#
    .SYNOPSIS
        System Info

    .DESCRIPTION
        The Get-SentinelOneSystemInfo cmdlet invokes the GET method of the /web/api/v2.1/system/info endpoint (System Info)

        Get the Console build, version, patch, and release information.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSystemInfo

        Returns the result of the /web/api/v2.1/system/info endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/system/info
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemInfo.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SystemInfo')]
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

        $ResourceUri = "/web/api/v2.1/system/info"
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

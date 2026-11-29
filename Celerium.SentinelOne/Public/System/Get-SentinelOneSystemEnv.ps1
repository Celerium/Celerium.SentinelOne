function Get-SentinelOneSystemEnv {
<#
    .SYNOPSIS
        System Environment

    .DESCRIPTION
        The Get-SentinelOneSystemEnv cmdlet invokes the GET method of the /web/api/v2.1/system/env endpoint (System Environment)

        Get environment details of the system

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSystemEnv

        Returns the result of the /web/api/v2.1/system/env endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/system/env
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemEnv.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SystemEnv')]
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

        $ResourceUri = "/web/api/v2.1/system/env"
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

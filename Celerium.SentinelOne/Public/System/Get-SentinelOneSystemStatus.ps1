function Get-SentinelOneSystemStatus {
<#
    .SYNOPSIS
        System Status

    .DESCRIPTION
        The Get-SentinelOneSystemStatus cmdlet invokes the GET method of the /web/api/v2.1/system/status endpoint (System Status)

        Get an indication of the system's health status.
        This command always returns a positive response when the Management Console and API server are up and running. In these cases, some features or capabilities might be impaired. This command does not require authentication.
        Rate limit: 1 call per second for each IP address that communicates with the Console.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSystemStatus

        Returns the result of the /web/api/v2.1/system/status endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/system/status
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemStatus.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SystemStatus')]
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

        $ResourceUri = "/web/api/v2.1/system/status"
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

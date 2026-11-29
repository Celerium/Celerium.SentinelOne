function Get-SentinelOneSystemStatusDb {
<#
    .SYNOPSIS
        Database Status

    .DESCRIPTION
        The Get-SentinelOneSystemStatusDb cmdlet invokes the GET method of the /web/api/v2.1/system/status/db endpoint (Database Status)

        [DEPRECATED] Works the same way as "System Status" endpoint.
        This command does not require authentication.
        Rate limit: 1 call per second for each IP address that communicates with the Console.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSystemStatusDb

        Returns the result of the /web/api/v2.1/system/status/db endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/system/status/db
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemStatusDb.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SystemStatusDb')]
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

        $ResourceUri = "/web/api/v2.1/system/status/db"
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

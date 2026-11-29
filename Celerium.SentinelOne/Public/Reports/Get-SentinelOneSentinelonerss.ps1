function Get-SentinelOneSentinelonerss {
<#
    .SYNOPSIS
        S1 RSS Feed

    .DESCRIPTION
        The Get-SentinelOneSentinelonerss cmdlet invokes the GET method of the /web/api/v2.1/sentinelonerss endpoint (S1 RSS Feed)

        Get the SentinelOne RSS feed. In the SentinelOne Management Console, we show the feed contents in the Dashboard.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSentinelonerss

        Returns the result of the /web/api/v2.1/sentinelonerss endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/sentinelonerss
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Reports/Get-SentinelOneSentinelonerss.html
#>

    [CmdletBinding()]
    [Alias('Get-S1Sentinelonerss')]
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

        $ResourceUri = "/web/api/v2.1/sentinelonerss"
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

function Get-SentinelOneDvEventsPqPing {
<#
    .SYNOPSIS
        [DEPRECATED] Ping a Power Query if results haven't been retrieved

    .DESCRIPTION
        The Get-SentinelOneDvEventsPqPing cmdlet invokes the GET method of the /web/api/v2.1/dv/events/pq-ping endpoint ([DEPRECATED] Ping a Power Query if results haven't been retrieved)

        Ping a Deep Visibility Power Query using the queryId if results have not returned from an initial Power Query or a previous ping.
        Use pq-ping soon after initiating a Power Query via the /web/api/v2.1/dv/events/pq endpoint.
        It is recommended to create a script that initiates the Power Query and then pings the query every few seconds to check the status and retrieve results when they are ready.
        If the ping is run after a significant delay, it may result in a 503 Service Unavailable response. This indicates that the results are no longer available due to cache eviction.

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

    .PARAMETER QueryId
        QueryId query param

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDvEventsPqPing

        Returns the result of the /web/api/v2.1/dv/events/pq-ping endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/dv/events/pq-ping
        Required permissions : SDL Data.viewEdr

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvEventsPqPing.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DvEventsPqPing')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$QueryId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/dv/events/pq-ping"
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

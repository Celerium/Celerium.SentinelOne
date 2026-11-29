function Get-SentinelOneDvQueryStatus {
<#
    .SYNOPSIS
        [DEPRECATED] Get Query Status

    .DESCRIPTION
        The Get-SentinelOneDvQueryStatus cmdlet invokes the GET method of the /web/api/v2.1/dv/query-status endpoint ([DEPRECATED] Get Query Status)

        Get that status of a Deep Visibility Query. When the status is FINISHED, you can get the results with the queryId in "Get Events".
        Deep Visibility requires Complete SKU.
        Rate limit: 1 call per second for each different user token.
        responseState can return these values: EMPTY_RESULTS, EVENTS_RUNNING, FAILED, FAILED_CLIENT, FINISHED, PLANNING, PROCESS_RUNNING, QUERY_CANCEL, QUERY_EXPIRED, QUERY_NOT_FOUND, QUERY_RUNNING, RUNNING, TIMED_OUT.

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

    .PARAMETER QueryId
        QueryId obtained when creating a query under Create Query. Example: "q1xx2xx3".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDvQueryStatus -QueryId '1234567890'

        Returns the result of the /web/api/v2.1/dv/query-status endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/dv/query-status
        Required permissions : SDL Data.viewEdr

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvQueryStatus.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DvQueryStatus')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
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

        $ResourceUri = "/web/api/v2.1/dv/query-status"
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

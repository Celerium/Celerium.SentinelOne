function Get-SentinelOneSdlQueriesById {
<#
    .SYNOPSIS
        Poll query

    .DESCRIPTION
        The Get-SentinelOneSdlQueriesById cmdlet invokes the GET method of the /sdl/v2/api/queries/{id} endpoint (Poll query)

        Poll a previously launched query by its unique identifier. Responses will return a 'QueryResult'. If the query has not yet completed, the 'data' field will be null. Once the query completes, 'data' will contain the full result set (up to configured limits). It is recommended to poll every second; queries expire after the configured TTL (default 30 seconds). The 'X-Dataset-Query-Forward-Tag' header value from the launch query response must be applied for routing.
        Authorization is accomplished via a Bearer service token in the request header. Service tokens are not tied to a specific user. Learn more about service users here: https://community.sentinelone.com/s/article/000005290.
        Due to limitations, clicking "Run on console" may not work as expected

    .PARAMETER Id
        The unique query identifier

    .PARAMETER XDatasetQueryForwardTag
        routing header

    .PARAMETER LastStepSeen
        The step to start return result from

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSdlQueriesById -Id '1234567890' -XDatasetQueryForwardTag 'Example' -LastStepSeen 10

        Returns the result of the /sdl/v2/api/queries/{id} endpoint

    .NOTES
        Endpoint : GET /sdl/v2/api/queries/{id}
        Required permissions : Skylight Query API.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/LongRunningQuery/Get-SentinelOneSdlQueriesById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SdlQueriesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$XDatasetQueryForwardTag,

        [Parameter(Mandatory = $true)]
        [int64]$LastStepSeen,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $RequestHeaders = @{}

        $ResourceUri = "/sdl/v2/api/queries/$([System.Uri]::EscapeDataString($Id))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'XDatasetQueryForwardTag'
        if ($PSBoundParameters.ContainsKey('XDatasetQueryForwardTag')) { $RequestHeaders['X-Dataset-Query-Forward-Tag'] = $XDatasetQueryForwardTag }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

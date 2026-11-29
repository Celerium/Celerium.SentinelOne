function Remove-SentinelOneSdlQueriesById {
<#
    .SYNOPSIS
        Delete query

    .DESCRIPTION
        The Remove-SentinelOneSdlQueriesById cmdlet invokes the DELETE method of the /sdl/v2/api/queries/{id} endpoint (Delete query)

        Remove query from the list of launched queries. Clients are required to call this after their query is complete. Subsequent polls using specified token will return not found response. The 'X-Dataset-Query-Forward-Tag' header value from the launch query response must be applied for routing.
        Authorization is accomplished via a Bearer service token in the request header. Service tokens are not tied to a specific user. Learn more about service users here: https://community.sentinelone.com/s/article/000005290.
        Due to limitations, clicking "Run on console" may not work as expected

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        The unique query identifier

    .PARAMETER XDatasetQueryForwardTag
        routing header

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneSdlQueriesById -Id '1234567890' -XDatasetQueryForwardTag 'Example' -WhatIf

        Shows the DELETE request to the /sdl/v2/api/queries/{id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /sdl/v2/api/queries/{id}
        Required permissions : Skylight Query API.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/LongRunningQuery/Remove-SentinelOneSdlQueriesById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1SdlQueriesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$XDatasetQueryForwardTag,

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
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

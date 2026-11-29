function Invoke-SentinelOneRequest {
<#
    .SYNOPSIS
        Makes an API request to SentinelOne

    .DESCRIPTION
        The Invoke-SentinelOneRequest cmdlet invokes an API request to the SentinelOne API

        This is an internal function that is used by all public functions

        GET requests are read-only. Any request that is not a GET request (or a GET request that
        is marked as -Destructive) is a write request. Write requests are never retried

        By default only the data of a response is returned. Use -Raw to return the full response
        (data, pagination, & errors). Binary responses (such as a downloaded file) are returned as a
        byte array or saved to a file with -OutFile

    .PARAMETER Method
        Defines the type of API method to use

        Allowed values:
        'GET', 'POST', 'PUT', 'PATCH', 'DELETE'

    .PARAMETER ResourceURI
        Defines the resource uri (url) path to use when creating the API call

        The path is appended to the base URI defined by Add-SentinelOneBaseURI

    .PARAMETER UriFilter
        Hashtable of query string parameters to append to the resource uri

        Arrays are sent as comma separated lists, dates are converted to UTC,
        and booleans are sent as lowercase true\false values

    .PARAMETER MultiValueParameter
        Defines the names of the UriFilter keys that must be sent as repeated
        key\value pairs instead of a comma separated list

    .PARAMETER Headers
        Hashtable of additional request headers

        The Authorization header cannot be overwritten

    .PARAMETER Data
        Optional object to send as the JSON request body

        A string is sent as is and must already be JSON, any other object is converted to JSON

    .PARAMETER AllResults
        Returns all items from an endpoint by following the pagination cursor

        Ignored for write requests

    .PARAMETER Raw
        Returns the full API response object (data, pagination, & errors)
        instead of only the data

    .PARAMETER Destructive
        Marks a GET request as a write request, used by the few GET endpoints that change data

    .PARAMETER OutFile
        Saves the response to the defined file instead of returning it, used by endpoints that
        download a file

        The file object is returned

    .EXAMPLE
        Invoke-SentinelOneRequest -Method GET -ResourceURI '/web/api/v2.1/accounts' -UriFilter @{ limit = 10 }

        Invoke a rest method against the defined resource using the provided query parameters

    .EXAMPLE
        Invoke-SentinelOneRequest -ResourceURI '/web/api/v2.1/sites' -UriFilter @{ accountIds = '1234567890' } -AllResults

        Returns every site under the account by following the pagination cursor

    .EXAMPLE
        Invoke-SentinelOneRequest -Method POST -ResourceURI '/web/api/v2.1/example' -Data @{ data = @{} }

        Sends a write request with a JSON body

    .EXAMPLE
        Invoke-SentinelOneRequest -ResourceURI '/web/api/v2.1/update/agent/download/1234567890' -OutFile '.\agent.msi'

        Saves the downloaded file & returns the file object

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Invoke-SentinelOneRequest.html
#>

    [CmdletBinding()]
    [Alias('Invoke-S1Request')]
    param (
        [Parameter()]
        [ValidateSet('GET', 'POST', 'PUT', 'PATCH', 'DELETE')]
        [string]$Method = 'GET',

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ResourceURI,

        [Parameter()]
        [hashtable]$UriFilter,

        [Parameter()]
        [string[]]$MultiValueParameter,

        [Parameter()]
        [hashtable]$Headers,

        [Parameter()]
        $Data,

        [Parameter()]
        [switch]$AllResults,

        [Parameter()]
        [switch]$Raw,

        [Parameter()]
        [switch]$Destructive,

        [Parameter()]
        [ValidateNotNullOrEmpty()]
        [string]$OutFile
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

        $IsWrite        = ($Method -ne 'GET') -or $Destructive
        $PageResults    = $AllResults -and -not $IsWrite

        $BaseUri = Get-SentinelOneBaseURI -WarningAction SilentlyContinue
        $ApiKey  = Get-SentinelOneAPIKey -AsPlainText -WarningAction SilentlyContinue
        if (-not $BaseUri -or -not $ApiKey) {
            throw "No authentication method or base uri found, please run Add-SentinelOneAPIKey & Add-SentinelOneBaseURI to continue"
        }

        # Windows PowerShell does not always negotiate TLS 1.2 by default
        if ($PSEdition -eq 'Desktop') {
            [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
        }

        $RequestHeaders = @{}
        foreach ($Key in $Headers.Keys) { $RequestHeaders[$Key] = $Headers[$Key] }
        $RequestHeaders['Authorization']    = "ApiToken $ApiKey"
        $RequestHeaders['Accept']           = if ($OutFile) { '*/*' } else { 'application/json' }

        $ResourceURI = '/' + $ResourceURI.TrimStart('/')

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $AllResponseData    = [System.Collections.Generic.List[object]]::new()
        $LastResponse       = $null
        $Page               = 1
        $PreviousCursor     = $null
        $MorePages          = $false

        $Filter = @{}
        foreach ($Key in $UriFilter.Keys) { $Filter[$Key] = $UriFilter[$Key] }

        do {

            $QueryString    = ConvertTo-SentinelOneQueryString -UriFilter $Filter -MultiValueParameter $MultiValueParameter
            $TargetUri      = $BaseUri + $ResourceURI
            if ($QueryString) { $TargetUri = $TargetUri + '?' + $QueryString }

            $InvokeParams = @{
                Method          = $Method
                Uri             = $TargetUri
                Headers         = $RequestHeaders
                UserAgent       = $SentinelOneModuleUserAgent
                UseBasicParsing = $true
                ErrorAction     = 'Stop'
            }

            if ($PSBoundParameters.ContainsKey('Data')) {
                $InvokeParams.Body          = if ($Data -is [string]) { $Data } else { ConvertTo-Json -InputObject $Data -Depth $SentinelOneModuleJSONConversionDepth -Compress }
                $InvokeParams.ContentType   = 'application/json; charset=utf-8'
            }

            # Keeps the API token out of the debug variable
            $DebugParams = @{} + $InvokeParams
            $DebugParams.Headers = @{} + $RequestHeaders
            $DebugParams.Headers['Authorization'] = 'ApiToken *******'
            Set-Variable -Name $ParameterName -Value $DebugParams -Scope Global -Force -Confirm:$false -WhatIf:$false

            $RetryCount = 0
            $RetryMax   = 3
            $Response   = $null

            while ($null -eq $Response) {

                try {
                    $WebResponse    = Invoke-WebRequest @InvokeParams
                    $Bytes          = $WebResponse.RawContentStream.ToArray()
                    $ContentType    = "$($WebResponse.Headers['Content-Type'])"

                    if ($OutFile) {
                        $Response = $Bytes
                    }
                    elseif ($ContentType -and $ContentType -notmatch 'json|text|xml|csv') {
                        # Binary data such as a downloaded file is returned as a byte array
                        $Response = $Bytes
                    }
                    else {
                        # Windows PowerShell decodes responses without a charset as ISO-8859-1
                        $Content = [System.Text.Encoding]::UTF8.GetString($Bytes)

                        if ($ContentType -match 'json' -or $Content.TrimStart() -match '^[\{\[]') {
                            if ($Content.Trim()) { $Response = $Content | ConvertFrom-Json }

                            # An array with zero or one item is not returned as an array when it is converted from JSON
                            if ($Content.TrimStart().StartsWith('[')) { $Response = @($Response | Where-Object { $null -ne $_ }) }
                        }
                        else { $Response = $Content }
                    }

                    if ($null -eq $Response -or ($Response -is [string] -and -not $Response.Trim())) { $Response = [PSCustomObject]@{} }
                }
                catch {

                    $ErrorRecord    = $_
                    $StatusCode     = $null
                    $RetryAfter     = $null

                    if ($ErrorRecord.Exception.Response) {
                        $StatusCode = [int]$ErrorRecord.Exception.Response.StatusCode
                        try {
                            $ResponseHeaders = $ErrorRecord.Exception.Response.Headers
                            if ($ResponseHeaders.GetType().Name -eq 'HttpResponseHeaders') {
                                if ($ResponseHeaders.RetryAfter.Delta) { $RetryAfter = [int]$ResponseHeaders.RetryAfter.Delta.TotalSeconds }
                            }
                            elseif ($ResponseHeaders['Retry-After']) { $RetryAfter = [int]$ResponseHeaders['Retry-After'] }
                        }
                        catch { Write-Verbose "[ $FunctionName ] - Unable to read the Retry-After header" }
                    }

                    # Prefer the error detail returned by the API
                    $Detail = $ErrorRecord.Exception.Message
                    if ($ErrorRecord.ErrorDetails.Message) {
                        try {
                            $ApiError = $ErrorRecord.ErrorDetails.Message | ConvertFrom-Json -ErrorAction Stop
                            if ($ApiError.errors) { $Detail = ($ApiError.errors | ForEach-Object { "$($_.title) $($_.detail)".Trim() }) -join '; ' }
                        }
                        catch { $Detail = $ErrorRecord.ErrorDetails.Message }
                    }

                    # A write request is never sent again because it could be applied twice
                    $Retryable = (-not $IsWrite) -and ( ( $null -eq $StatusCode ) -or ( $StatusCode -in 429, 502, 503, 504 ) )

                    if (-not $Retryable) {
                        Write-Warning 'The [ Invoke_SentinelOneRequest_Parameters & CmdletName_Parameters ] variables can provide extra details'
                        switch ($StatusCode) {
                            401     { throw "Invoke-SentinelOneRequest : [ 401 ] Unauthorized, verify the API token - [ $ResourceURI ]" }
                            403     { throw "Invoke-SentinelOneRequest : [ 403 ] Forbidden, the API token is missing permissions or scope - [ $ResourceURI ]" }
                            404     { throw "Invoke-SentinelOneRequest : [ 404 ] URI not found - [ $ResourceURI ]" }
                            default { throw "Invoke-SentinelOneRequest : [ $StatusCode ] $Detail - [ $ResourceURI ]" }
                        }
                    }

                    $RetryCount++
                    if ($RetryCount -ge $RetryMax) {
                        throw "Invoke-SentinelOneRequest : Maximum retry attempts reached [ $RetryCount/$RetryMax ] - [ $StatusCode ] $Detail - [ $ResourceURI ]"
                    }

                    $WaitTime = [Math]::Min( [Math]::Pow(2, $RetryCount) + (Get-Random -Minimum 0 -Maximum 5), 60 )
                    if ($RetryAfter) { $WaitTime = [Math]::Min($RetryAfter, 120) }

                    Write-Warning "Invoke-SentinelOneRequest : [ $StatusCode ] Retrying request [ $ResourceURI ] in [ $WaitTime ] seconds - Attempt [ $RetryCount/$RetryMax ]"
                    Start-Sleep -Seconds $WaitTime

                }

            }

            $LastResponse   = $Response
            $MorePages      = $false

            if ($PageResults -and $Response.PSObject.Properties['data']) {

                Write-Verbose "[ $FunctionName ] - Processing page [ $Page ]"
                $AllResponseData.AddRange(@($Response.data))

                $NextCursor = $Response.pagination.nextCursor
                if ($NextCursor -and $NextCursor -ne $PreviousCursor) {
                    $Filter['cursor']   = $NextCursor
                    $PreviousCursor     = $NextCursor
                    $MorePages          = $true
                    $Page++
                }

            }

        } while ($MorePages)

        if ($OutFile) {
            $OutPath = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutFile)
            [System.IO.File]::WriteAllBytes($OutPath, [byte[]]$LastResponse)
            return (Get-Item -LiteralPath $OutPath)
        }

        $WasPaged = $PageResults -and $LastResponse.PSObject.Properties['data']

        if ($WasPaged -and $Raw) {
            return [PSCustomObject]@{
                data        = $AllResponseData.ToArray()
                pagination  = [PSCustomObject]@{ totalItems = $LastResponse.pagination.totalItems; nextCursor = $null }
                errors      = $LastResponse.errors
            }
        }
        if ($WasPaged)  { return $AllResponseData.ToArray() }
        if ($Raw)       { return $LastResponse }

        if ($LastResponse -is [byte[]]) { return ,$LastResponse }

        if ($LastResponse.PSObject.Properties['data']) { return $LastResponse.data }

        return $LastResponse

    }

    end {}

}

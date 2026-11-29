function Get-SentinelOneDvFetchFile {
<#
    .SYNOPSIS
        Download source process file

    .DESCRIPTION
        The Get-SentinelOneDvFetchFile cmdlet invokes the GET method of the /web/api/v2.1/dv/fetch-file endpoint (Download source process file)

        Download the source process file associated with a Deep Visibility event.

    .PARAMETER DownloadToken
        Download token

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDvFetchFile -DownloadToken 'Example'

        Returns the result of the /web/api/v2.1/dv/fetch-file endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/dv/fetch-file
        Required permissions : Deep Visibility.fileFetch

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvFetchFile.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DvFetchFile')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$DownloadToken,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/dv/fetch-file"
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

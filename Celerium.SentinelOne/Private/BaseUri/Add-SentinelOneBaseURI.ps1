function Add-SentinelOneBaseURI {
<#
    .SYNOPSIS
        Sets the base URI for the SentinelOne API connection

    .DESCRIPTION
        The Add-SentinelOneBaseURI cmdlet sets the base URI which is used
        to construct the full URI for all API calls

        Only the scheme and host of the console URL are kept, the API paths such as
        /web/api/v2.1 are added by each function

    .PARAMETER BaseURI
        Sets the base URI for the SentinelOne API connection

        This is the URL of your SentinelOne management console and must use https

        Example: https://usea1-partners.sentinelone.net

    .EXAMPLE
        Add-SentinelOneBaseURI -BaseURI 'https://usea1-partners.sentinelone.net'

        The base URI will use https://usea1-partners.sentinelone.net

    .EXAMPLE
        'https://usea1-partners.sentinelone.net/web/api/v2.1' | Add-SentinelOneBaseURI

        The base URI is passed in from the pipeline and only the scheme & host are kept
        https://usea1-partners.sentinelone.net

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Add-SentinelOneBaseURI.html
#>

    [CmdletBinding(DefaultParameterSetName = 'CustomUri')]
    [Alias('Set-SentinelOneBaseURI', 'Add-S1BaseURI', 'Set-S1BaseURI')]
    Param (
        [Parameter(Mandatory = $true, ValueFromPipeline = $true, Position = 0)]
        [ValidateNotNullOrEmpty()]
        [string]$BaseURI
    )

    begin {}

    process {

        $ParsedUri = $null
        if (-not [System.Uri]::TryCreate($BaseURI.Trim(), [System.UriKind]::Absolute, [ref]$ParsedUri) -or $ParsedUri.Scheme -ne 'https') {
            throw "The base URI [ $BaseURI ] is not valid, it must be an absolute https url such as https://usea1-partners.sentinelone.net"
        }

        $NormalizedUri = $ParsedUri.GetLeftPart([System.UriPartial]::Authority)

        Write-Verbose "Using URI: [ $NormalizedUri ]"
        Set-Variable -Name 'SentinelOneModuleBaseUri'           -Value $NormalizedUri                       -Option ReadOnly -Scope Global -Force
        Set-Variable -Name 'SentinelOneModuleBaseUriComplete'   -Value ($NormalizedUri + '/web/api/v2.1')   -Option ReadOnly -Scope Global -Force

    }

    end {}

}

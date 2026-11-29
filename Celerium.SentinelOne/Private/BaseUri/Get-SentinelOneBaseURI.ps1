function Get-SentinelOneBaseURI {
<#
    .SYNOPSIS
        Shows the SentinelOne base URI

    .DESCRIPTION
        The Get-SentinelOneBaseURI cmdlet shows the SentinelOne base URI from
        the global variable

    .PARAMETER AndApiUri
        Also include the default API path (/web/api/v2.1)

    .EXAMPLE
        Get-SentinelOneBaseURI

        Shows the SentinelOne base URI value defined in the global variable

    .EXAMPLE
        Get-SentinelOneBaseURI -AndApiUri

        Shows the SentinelOne base URI value with the default API path defined in the global variable

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Get-SentinelOneBaseURI.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    [Alias('Get-S1BaseURI')]
    Param (
        [Parameter(Mandatory = $false)]
        [switch]$AndApiUri
    )

    begin {}

    process {

        if ([bool]$SentinelOneModuleBaseUri) {
            if ($AndApiUri) { $SentinelOneModuleBaseUriComplete }
            else { $SentinelOneModuleBaseUri }
        }
        else { Write-Warning "The SentinelOne base URI is not set. Run Add-SentinelOneBaseURI to set the base URI." }

    }

    end {}

}

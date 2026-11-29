function Get-SentinelOneAPIKey {
<#
    .SYNOPSIS
        Gets the SentinelOne API token

    .DESCRIPTION
        The Get-SentinelOneAPIKey cmdlet gets the SentinelOne API token from
        the global variable

        By default the token is returned as a SecureString

    .PARAMETER AsPlainText
        Decrypt and return the API token in plain text

    .EXAMPLE
        Get-SentinelOneAPIKey

        Gets the API token and returns it as a SecureString

    .EXAMPLE
        Get-SentinelOneAPIKey -AsPlainText

        Gets the API token and returns it as plain text

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Get-SentinelOneAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    [Alias('Get-S1APIKey')]
    Param (
        [Parameter(Mandatory = $false)]
        [switch]$AsPlainText
    )

    begin {}

    process {

        try {

            if ($SentinelOneModuleApiSecretKey) {

                if ($AsPlainText) {
                    $BSTR = [System.Runtime.InteropServices.Marshal]::SecureStringToBSTR($SentinelOneModuleApiSecretKey)
                    [System.Runtime.InteropServices.Marshal]::PtrToStringBSTR($BSTR)
                }
                else { $SentinelOneModuleApiSecretKey }

            }
            else { Write-Warning "The SentinelOne API token is not set. Run Add-SentinelOneAPIKey to set the API token" }

        }
        catch {
            Write-Error $_
        }
        finally {
            if ($BSTR) { [System.Runtime.InteropServices.Marshal]::ZeroFreeBSTR($BSTR) }
        }

    }

    end {}

}

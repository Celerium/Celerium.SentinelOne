function Remove-SentinelOneBaseURI {
<#
    .SYNOPSIS
        Removes the SentinelOne base URI global variable

    .DESCRIPTION
        The Remove-SentinelOneBaseURI cmdlet removes the SentinelOne base URI from
        the global variable

    .EXAMPLE
        Remove-SentinelOneBaseURI

        Removes the SentinelOne base URI value from the global variable

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Remove-SentinelOneBaseURI.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Destroy', SupportsShouldProcess, ConfirmImpact = 'None')]
    [Alias('Remove-S1BaseURI')]
    Param ()

    begin {}

    process {

        switch ([bool]$SentinelOneModuleBaseUri) {

            $true   {
                if ($PSCmdlet.ShouldProcess('SentinelOneModuleBaseUri')) {
                    Remove-Variable -Name "SentinelOneModuleBaseUri" -Scope Global -Force
                    Remove-Variable -Name "SentinelOneModuleBaseUriComplete" -Scope Global -Force
                }
            }
            $false  { Write-Warning "The SentinelOne base URI variable is not set. Nothing to remove" }

        }

    }

    end {}

}
function Remove-SentinelOneAPIKey {
<#
    .SYNOPSIS
        Removes the API token from the global variables

    .DESCRIPTION
        The Remove-SentinelOneAPIKey cmdlet removes the API token
        from the global variables

    .EXAMPLE
        Remove-SentinelOneAPIKey

        Removes the API token from the global variables

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Remove-SentinelOneAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Destroy', SupportsShouldProcess, ConfirmImpact = 'None')]
    [Alias('Remove-S1APIKey')]
    Param ()

    begin {}

    process {

        if ([bool]$SentinelOneModuleApiSecretKey) {
            if ($PSCmdlet.ShouldProcess('SentinelOneModuleApiSecretKey')) {
                Remove-Variable -Name 'SentinelOneModuleApiSecretKey' -Scope Global -Force
            }
        }
        else { Write-Warning "The SentinelOne API token is not set. Nothing to remove" }

    }

    end {}

}

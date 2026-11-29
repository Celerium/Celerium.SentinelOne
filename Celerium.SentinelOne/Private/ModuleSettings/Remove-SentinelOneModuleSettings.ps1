function Remove-SentinelOneModuleSettings {
<#
    .SYNOPSIS
        Removes the stored SentinelOne configuration folder

    .DESCRIPTION
        The Remove-SentinelOneModuleSettings cmdlet removes the SentinelOne folder and its files
        This cmdlet also has the option to remove sensitive SentinelOne variables as well

        By default configuration files are stored in the following location and will be removed:
            $env:USERPROFILE\Celerium.SentinelOne

    .PARAMETER SentinelOneConfigPath
        Define the location of the SentinelOne configuration folder

        By default the configuration folder is located at:
            $env:USERPROFILE\Celerium.SentinelOne

    .PARAMETER AndVariables
        Define if sensitive SentinelOne variables should be removed as well

        By default the variables are not removed

    .EXAMPLE
        Remove-SentinelOneModuleSettings

        Checks to see if the default configuration folder exists and removes it if it does

        The default location of the SentinelOne configuration folder is:
            $env:USERPROFILE\Celerium.SentinelOne

    .EXAMPLE
        Remove-SentinelOneModuleSettings -SentinelOneConfigPath C:\Celerium.SentinelOne -AndVariables

        Checks to see if the defined configuration folder exists and removes it if it does
        If sensitive SentinelOne variables exist then they are removed as well

        The location of the SentinelOne configuration folder in this example is:
            C:\Celerium.SentinelOne

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Remove-SentinelOneModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Destroy',SupportsShouldProcess, ConfirmImpact = 'None')]
    [Alias('Remove-S1ModuleSettings')]
    Param (
        [Parameter()]
        [string]$SentinelOneConfigPath = $(Join-Path -Path $Home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.SentinelOne"}else{".Celerium.SentinelOne"}) ),

        [Parameter()]
        [switch]$AndVariables
    )

    begin {}

    process {

        if(Test-Path $SentinelOneConfigPath)  {

            Remove-Item -Path $SentinelOneConfigPath -Recurse -Force -WhatIf:$WhatIfPreference

            If ($AndVariables) {
                Remove-SentinelOneApiKey
                Remove-SentinelOneBaseUri
            }

            if ($WhatIfPreference -eq $false) {

                if (!(Test-Path $SentinelOneConfigPath)) {
                    Write-Output "The Celerium.SentinelOne configuration folder has been removed successfully from [ $SentinelOneConfigPath ]"
                }
                else {
                    Write-Error "The Celerium.SentinelOne configuration folder could not be removed from [ $SentinelOneConfigPath ]"
                }

            }

        }
        else {
            Write-Warning "No configuration folder found at [ $SentinelOneConfigPath ]"
        }

    }

    end {}

}
function Get-SentinelOneModuleSettings {
<#
    .SYNOPSIS
        Gets the saved SentinelOne configuration settings

    .DESCRIPTION
        The Get-SentinelOneModuleSettings cmdlet gets the saved SentinelOne configuration settings
        from the local system

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.SentinelOne

    .PARAMETER SentinelOneConfigPath
        Define the location to store the SentinelOne configuration file

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.SentinelOne

    .PARAMETER SentinelOneConfigFile
        Define the name of the SentinelOne configuration file

        By default the configuration file is named:
            config.psd1

    .PARAMETER OpenConfigFile
        Opens the SentinelOne configuration file

    .EXAMPLE
        Get-SentinelOneModuleSettings

        Gets the contents of the configuration file that was created with the
        Export-SentinelOneModuleSettings

        The default location of the SentinelOne configuration file is:
            $env:USERPROFILE\Celerium.SentinelOne\config.psd1

    .EXAMPLE
        Get-SentinelOneModuleSettings -SentinelOneConfigPath C:\Celerium.SentinelOne -SentinelOneConfigFile MyConfig.psd1 -OpenConfigFile

        Opens the configuration file from the defined location in the default editor

        The location of the SentinelOne configuration file in this example is:
            C:\Celerium.SentinelOne\MyConfig.psd1

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Get-SentinelOneModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Index')]
    [Alias('Get-S1ModuleSettings')]
    Param (
        [Parameter()]
        [string]$SentinelOneConfigPath = $(Join-Path -Path $Home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.SentinelOne"}else{".Celerium.SentinelOne"}) ),

        [Parameter()]
        [string]$SentinelOneConfigFile = 'config.psd1',

        [Parameter()]
        [switch]$OpenConfigFile
    )

    begin {
        $SentinelOneConfig = Join-Path -Path $SentinelOneConfigPath -ChildPath $SentinelOneConfigFile
    }

    process {

        if (Test-Path -Path $SentinelOneConfig) {

            if($OpenConfigFile) {
                Invoke-Item -Path $SentinelOneConfig
            }
            else{
                Import-LocalizedData -BaseDirectory $SentinelOneConfigPath -FileName $SentinelOneConfigFile
            }

        }
        else{
            Write-Verbose "No configuration file found at [ $SentinelOneConfig ]"
        }

    }

    end {}

}
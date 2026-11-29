function Import-SentinelOneModuleSettings {
<#
    .SYNOPSIS
        Imports the SentinelOne BaseURI, API, & JSON configuration information to the current session

    .DESCRIPTION
        The Import-SentinelOneModuleSettings cmdlet imports the SentinelOne BaseURI, API, & JSON configuration
        information stored in the SentinelOne configuration file to the users current session

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.SentinelOne

        The SENTINELONE_BASE_URI & SENTINELONE_API_KEY environment variables are also supported and
        take precedence over the values stored in the configuration file

    .PARAMETER SentinelOneConfigPath
        Define the location to store the SentinelOne configuration file

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.SentinelOne

    .PARAMETER SentinelOneConfigFile
        Define the name of the SentinelOne configuration file

        By default the configuration file is named:
            config.psd1

    .EXAMPLE
        Import-SentinelOneModuleSettings

        Validates that the configuration file created with the Export-SentinelOneModuleSettings cmdlet exists
        then imports the stored data into the current users session

        The default location of the SentinelOne configuration file is:
            $env:USERPROFILE\Celerium.SentinelOne\config.psd1

    .EXAMPLE
        Import-SentinelOneModuleSettings -SentinelOneConfigPath C:\Celerium.SentinelOne -SentinelOneConfigFile MyConfig.psd1

        Validates that the configuration file created with the Export-SentinelOneModuleSettings cmdlet exists
        then imports the stored data into the current users session

        The location of the SentinelOne configuration file in this example is:
            C:\Celerium.SentinelOne\MyConfig.psd1

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Import-SentinelOneModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Set')]
    [Alias('Import-S1ModuleSettings')]
    Param (
        [Parameter()]
        [string]$SentinelOneConfigPath = $(Join-Path -Path $Home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.SentinelOne"}else{".Celerium.SentinelOne"}) ),

        [Parameter()]
        [string]$SentinelOneConfigFile = 'config.psd1'
    )

    begin {

        $SentinelOneConfig = Join-Path -Path $SentinelOneConfigPath -ChildPath $SentinelOneConfigFile

        $ModuleVersion = if ($MyInvocation.MyCommand.Version) { $MyInvocation.MyCommand.Version.ToString() } else { '1.0.0' }

        switch ($PSVersionTable.PSEdition){
            'Core'      { $UserAgent = "Celerium.SentinelOne/$ModuleVersion - PowerShell/$($PSVersionTable.PSVersion) ($($PSVersionTable.Platform) $($PSVersionTable.OS))" }
            'Desktop'   { $UserAgent = "Celerium.SentinelOne/$ModuleVersion - WindowsPowerShell/$($PSVersionTable.PSVersion) ($($PSVersionTable.BuildVersion))" }
            default     { $UserAgent = "Celerium.SentinelOne/$ModuleVersion - PowerShell/$($PSVersionTable.PSVersion)" }
        }

    }

    process {

        Set-Variable -Name "SentinelOneModuleUserAgent"            -Value $UserAgent -Scope Global -Force
        Set-Variable -Name "SentinelOneModuleJSONConversionDepth"  -Value 100 -Scope Global -Force

        if (Test-Path -Path $SentinelOneConfig) {

            try {
                $TempConfig = Import-PowerShellDataFile -Path $SentinelOneConfig -ErrorAction Stop

                Set-Variable -Name "SentinelOneModuleBaseUri"           -Value $TempConfig.SentinelOneModuleBaseUri             -Option ReadOnly -Scope Global -Force
                Set-Variable -Name "SentinelOneModuleBaseUriComplete"   -Value $TempConfig.SentinelOneModuleBaseUriComplete     -Option ReadOnly -Scope Global -Force

                if ($TempConfig.SentinelOneModuleJSONConversionDepth) {
                    Set-Variable -Name "SentinelOneModuleJSONConversionDepth" -Value ([int]$TempConfig.SentinelOneModuleJSONConversionDepth) -Scope Global -Force
                }

                if ($TempConfig.SentinelOneModuleApiSecretKey) {
                    $SecretKey = ConvertTo-SecureString $TempConfig.SentinelOneModuleApiSecretKey
                    Set-Variable -Name "SentinelOneModuleApiSecretKey"  -Value $SecretKey -Option ReadOnly -Scope Global -Force
                }

                Write-Verbose "Celerium.SentinelOne Module configuration loaded successfully from [ $SentinelOneConfig ]"
            }
            catch {
                Write-Warning "The Celerium.SentinelOne Module configuration at [ $SentinelOneConfig ] could not be loaded - $($_.Exception.Message)"
            }
            finally {
                Remove-Variable -Name "TempConfig" -ErrorAction SilentlyContinue
            }

        }
        else {
            Write-Verbose "No configuration file found at [ $SentinelOneConfig ] run Add-SentinelOneAPIKey & Add-SentinelOneBaseURI to get started"
        }

        # Environment variables take precedence & are the recommended method for CI\CD, Linux, & macOS
        if ($env:SENTINELONE_BASE_URI) {
            try { Add-SentinelOneBaseURI -BaseUri $env:SENTINELONE_BASE_URI }
            catch { Write-Warning "The SENTINELONE_BASE_URI environment variable is not valid - $($_.Exception.Message)" }
        }

        if ($env:SENTINELONE_API_KEY) {
            Add-SentinelOneAPIKey -ApiKey $env:SENTINELONE_API_KEY
        }

    }

    end {}

}

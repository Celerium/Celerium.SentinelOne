function Export-SentinelOneModuleSettings {
<#
    .SYNOPSIS
        Exports the SentinelOne BaseURI, API, & JSON configuration information to file

    .DESCRIPTION
        The Export-SentinelOneModuleSettings cmdlet exports the SentinelOne BaseURI, API, & JSON configuration information to file

        Making use of PowerShell's System.Security.SecureString type, exporting module settings encrypts your API token in a format
        that can only be unencrypted with the your Windows account as this encryption is tied to your user principal
        This means that you cannot copy your configuration file to another computer or user account and expect it to work

        On Linux & macOS the SecureString is NOT encrypted, it is recommended to use the SENTINELONE_BASE_URI &
        SENTINELONE_API_KEY environment variables or a secret store instead

    .PARAMETER SentinelOneConfigPath
        Define the location to store the SentinelOne configuration file

        By default the configuration file is stored in the following location:
            $env:USERPROFILE\Celerium.SentinelOne

    .PARAMETER SentinelOneConfigFile
        Define the name of the SentinelOne configuration file

        By default the configuration file is named:
            config.psd1

    .EXAMPLE
        Export-SentinelOneModuleSettings

        Validates that the BaseURI, API, and JSON depth are set then exports their values
        to the current user's SentinelOne configuration file located at:
            $env:USERPROFILE\Celerium.SentinelOne\config.psd1

    .EXAMPLE
        Export-SentinelOneModuleSettings -SentinelOneConfigPath C:\Celerium.SentinelOne -SentinelOneConfigFile MyConfig.psd1

        Validates that the BaseURI, API, and JSON depth are set then exports their values
        to the current user's SentinelOne configuration file located at:
            C:\Celerium.SentinelOne\MyConfig.psd1

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Export-SentinelOneModuleSettings.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Set')]
    [Alias('Export-S1ModuleSettings')]
    Param (
        [Parameter()]
        [string]$SentinelOneConfigPath = $(Join-Path -Path $Home -ChildPath $(if ($IsWindows -or $PSEdition -eq 'Desktop') {"Celerium.SentinelOne"}else{".Celerium.SentinelOne"}) ),

        [Parameter()]
        [string]$SentinelOneConfigFile = 'config.psd1'
    )

    begin {}

    process {

        if ($IsWindows -or $PSEdition -eq 'Desktop') {
            Write-Verbose "Secrets are stored using the Windows Data Protection API (DPAPI)"
        }
        else {
            Write-Warning "DPAPI provides user context encryption in Windows but NOT in other operating systems like Linux or UNIX. It is recommended to use the SENTINELONE_BASE_URI & SENTINELONE_API_KEY environment variables or a more secure & cross-platform storage method"
        }

        $SentinelOneConfig = Join-Path -Path $SentinelOneConfigPath -ChildPath $SentinelOneConfigFile

        $GlobalModuleVariables = @('SentinelOneModuleBaseUri', 'SentinelOneModuleBaseUriComplete', 'SentinelOneModuleApiSecretKey', 'SentinelOneModuleJSONConversionDepth')

        $MissingVariables = foreach ($GlobalVariable in $GlobalModuleVariables) {
            if (-not (Get-Variable -Name $GlobalVariable -ErrorAction SilentlyContinue)) { $GlobalVariable }
        }

        if ($MissingVariables) {
            throw "Failed to export SentinelOne Module settings, the required module variables [ $($MissingVariables -join ', ') ] are not set"
        }

        $SecureString = $SentinelOneModuleApiSecretKey | ConvertFrom-SecureString

        if ($IsWindows -or $PSEdition -eq 'Desktop') {
            New-Item -Path $SentinelOneConfigPath -ItemType Directory -Force | ForEach-Object { $_.Attributes = $_.Attributes -bor "Hidden" }
        }
        else {
            New-Item -Path $SentinelOneConfigPath -ItemType Directory -Force > $null
        }

@"
@{
    SentinelOneModuleBaseUri             = '$($SentinelOneModuleBaseUri -replace "'","''")'
    SentinelOneModuleBaseUriComplete     = '$($SentinelOneModuleBaseUriComplete -replace "'","''")'
    SentinelOneModuleApiSecretKey        = '$SecureString'
    SentinelOneModuleJSONConversionDepth = '$SentinelOneModuleJSONConversionDepth'
}
"@ | Out-File -FilePath $SentinelOneConfig -Force

    }

    end {}

}

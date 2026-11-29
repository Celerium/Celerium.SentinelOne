<#
.NOTES
    Copyright 1990-2025 Celerium

    NAME: Export-SentinelOneModuleSettings.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Export, Import, Get, & Remove SentinelOneModuleSettings functions

.DESCRIPTION
    Pester tests for the module settings functions

    The SecureString encryption cmdlets are mocked so that the tests behave the same on
    Windows, Linux, & macOS. A real DPAPI round trip is only tested on Windows

.PARAMETER ModuleName
    The name of the local module to import

.PARAMETER Version
    The version of the local module to import

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.LINK
    https://celerium.org

#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$ModuleName = 'Celerium.SentinelOne',

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string]$Version,

    [Parameter(Mandatory=$true)]
    [ValidateSet('built','notBuilt')]
    [string]$BuildTarget
)

BeforeAll {
    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget

    $ExportPath = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath "Celerium.SentinelOne_Test_$([guid]::NewGuid().ToString('N'))"
}

AfterAll {
    if (Test-Path -Path $ExportPath) { Remove-Item -Path $ExportPath -Recurse -Force }
    Remove-TestModule -ModuleName $ModuleName
}

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name
    $IsWindowsPlatform = ($PSEdition -eq 'Desktop' -or $IsWindows)
}

Describe "Testing the module settings functions with [ $PesterTestName ]" -Tag @('moduleSettings') {

    BeforeEach {
        Remove-SentinelOneAPIKey -WarningAction SilentlyContinue
        Remove-SentinelOneBaseURI -WarningAction SilentlyContinue
        if (Test-Path -Path $ExportPath) { Remove-Item -Path $ExportPath -Recurse -Force }

        Mock ConvertFrom-SecureString -ModuleName $ModuleName { 'ENCRYPTEDVALUE' }
        Mock ConvertTo-SecureString -ModuleName $ModuleName { Microsoft.PowerShell.Security\ConvertTo-SecureString @PesterBoundParameters }
        Mock ConvertTo-SecureString -ModuleName $ModuleName -ParameterFilter { -not $AsPlainText } {
            Microsoft.PowerShell.Security\ConvertTo-SecureString -String 'restored-token' -AsPlainText -Force
        }
    }

    Context "[ Export-SentinelOneModuleSettings ] testing function" {

        It "Throws when the required settings are not set" {
            { Export-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WarningAction SilentlyContinue } | Should -Throw '*not set*'
            Test-Path -Path $ExportPath | Should -BeFalse
        }

        It "Should export successfully" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Add-SentinelOneAPIKey -ApiKey '12345'
            Export-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WarningAction SilentlyContinue
            Join-Path -Path $ExportPath -ChildPath 'config.psd1' | Should -Exist
        }

        It "Configuration directory should be hidden on Windows" -Skip:(-not $IsWindowsPlatform) {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Add-SentinelOneAPIKey -ApiKey '12345'
            Export-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WarningAction SilentlyContinue
            (Get-Item -Path $ExportPath -Force).Attributes | Should -BeLike '*Hidden*'
        }

        It "Configuration file should contain required values & no plain text token" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Add-SentinelOneAPIKey -ApiKey 'plain-text-token'
            Export-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WarningAction SilentlyContinue

            $ConfigFile = Import-PowerShellDataFile -Path (Join-Path -Path $ExportPath -ChildPath 'config.psd1')
            $ConfigFile.SentinelOneModuleBaseUri                | Should -Be 'https://example.sentinelone.net'
            $ConfigFile.SentinelOneModuleBaseUriComplete        | Should -Be 'https://example.sentinelone.net/web/api/v2.1'
            $ConfigFile.SentinelOneModuleApiSecretKey           | Should -Be 'ENCRYPTEDVALUE'
            $ConfigFile.SentinelOneModuleJSONConversionDepth    | Should -Not -BeNullOrEmpty

            Get-Content -Path (Join-Path -Path $ExportPath -ChildPath 'config.psd1') -Raw | Should -Not -Match 'plain-text-token'
        }

        It "Uses a custom configuration file name" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Add-SentinelOneAPIKey -ApiKey '12345'
            Export-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -SentinelOneConfigFile 'MyConfig.psd1' -WarningAction SilentlyContinue
            Join-Path -Path $ExportPath -ChildPath 'MyConfig.psd1' | Should -Exist
        }

    }

    Context "[ Get-SentinelOneModuleSettings ] testing function" {

        It "Returns nothing when there is no configuration file" {
            Get-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath | Should -BeNullOrEmpty
        }

        It "Returns the stored configuration" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Add-SentinelOneAPIKey -ApiKey '12345'
            Export-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WarningAction SilentlyContinue

            (Get-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath).SentinelOneModuleBaseUri | Should -Be 'https://example.sentinelone.net'
        }

    }

    Context "[ Import-SentinelOneModuleSettings ] testing function" {

        It "Sets the user agent & JSON depth when there is no configuration file" {
            Import-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath
            $SentinelOneModuleUserAgent | Should -Match '^Celerium.SentinelOne/'
            $SentinelOneModuleJSONConversionDepth | Should -Be 100
        }

        It "Imports the stored configuration" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Add-SentinelOneAPIKey -ApiKey '12345'
            Export-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WarningAction SilentlyContinue

            Remove-SentinelOneAPIKey
            Remove-SentinelOneBaseURI
            Import-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath

            Get-SentinelOneBaseURI | Should -Be 'https://example.sentinelone.net'
            Get-SentinelOneAPIKey -AsPlainText | Should -Be 'restored-token'
        }

        It "Warns instead of failing when the configuration file is corrupt" {
            New-Item -Path $ExportPath -ItemType Directory -Force > $null
            Set-Content -Path (Join-Path -Path $ExportPath -ChildPath 'config.psd1') -Value 'this is not a data file'
            Import-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WarningVariable ImportWarning -WarningAction SilentlyContinue
            $ImportWarning | Should -Not -BeNullOrEmpty
        }

        It "Uses the environment variables" {
            $SavedBase = $env:SENTINELONE_BASE_URI
            $SavedKey  = $env:SENTINELONE_API_KEY
            try {
                $env:SENTINELONE_BASE_URI   = 'https://env.sentinelone.net/'
                $env:SENTINELONE_API_KEY    = 'env-token'
                Import-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath

                Get-SentinelOneBaseURI | Should -Be 'https://env.sentinelone.net'
                Get-SentinelOneAPIKey -AsPlainText | Should -Be 'env-token'
            }
            finally {
                $env:SENTINELONE_BASE_URI   = $SavedBase
                $env:SENTINELONE_API_KEY    = $SavedKey
            }
        }

        It "Warns when the base uri environment variable is not valid" {
            $SavedBase = $env:SENTINELONE_BASE_URI
            try {
                $env:SENTINELONE_BASE_URI = 'http://insecure.example.org'
                Import-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WarningVariable EnvWarning -WarningAction SilentlyContinue
                $EnvWarning | Should -Not -BeNullOrEmpty
                Get-SentinelOneBaseURI -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            }
            finally { $env:SENTINELONE_BASE_URI = $SavedBase }
        }

    }

    Context "[ Remove-SentinelOneModuleSettings ] testing function" {

        It "Warns when the configuration folder does not exist" {
            Remove-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WarningVariable RemoveWarning -WarningAction SilentlyContinue
            $RemoveWarning | Should -Not -BeNullOrEmpty
        }

        It "Honors -WhatIf" {
            New-Item -Path $ExportPath -ItemType Directory -Force > $null
            Remove-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WhatIf
            Test-Path -Path $ExportPath | Should -BeTrue
        }

        It "Removes the configuration folder" {
            New-Item -Path $ExportPath -ItemType Directory -Force > $null
            Remove-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath | Out-Null
            Test-Path -Path $ExportPath | Should -BeFalse
        }

        It "Removes the module variables with -AndVariables" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Add-SentinelOneAPIKey -ApiKey '12345'
            New-Item -Path $ExportPath -ItemType Directory -Force > $null

            Remove-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -AndVariables | Out-Null

            Get-SentinelOneBaseURI -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            Get-SentinelOneAPIKey -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

    }

}

Describe "Testing the module settings round trip using the Windows Data Protection API with [ $PesterTestName ]" -Tag @('moduleSettings') -Skip:(-not $IsWindowsPlatform) {

    BeforeEach {
        Remove-SentinelOneAPIKey -WarningAction SilentlyContinue
        Remove-SentinelOneBaseURI -WarningAction SilentlyContinue
        if (Test-Path -Path $ExportPath) { Remove-Item -Path $ExportPath -Recurse -Force }
    }

    It "Encrypts & restores the API token without mocks" {
        Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
        Add-SentinelOneAPIKey -ApiKey 'dpapi-token'

        Export-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath -WarningAction SilentlyContinue
        Get-Content -Path (Join-Path -Path $ExportPath -ChildPath 'config.psd1') -Raw | Should -Not -Match 'dpapi-token'

        Remove-SentinelOneAPIKey
        Remove-SentinelOneBaseURI
        Import-SentinelOneModuleSettings -SentinelOneConfigPath $ExportPath

        Get-SentinelOneAPIKey -AsPlainText | Should -Be 'dpapi-token'
        Get-SentinelOneBaseURI | Should -Be 'https://example.sentinelone.net'
    }

}

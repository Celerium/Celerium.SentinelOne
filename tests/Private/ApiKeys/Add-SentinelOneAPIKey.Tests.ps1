<#
.NOTES
    Copyright 1990-2025 Celerium

    NAME: Add-SentinelOneAPIKey.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Add-SentinelOneAPIKey, Get-SentinelOneAPIKey, & Remove-SentinelOneAPIKey functions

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
}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name
    $CommandName = $PesterTestName -replace '.Tests.ps1',''
}

Describe "Testing the API key functions with [ $PesterTestName ]" -Tag @('apiKeys') {

    BeforeEach {
        Remove-SentinelOneAPIKey -WarningAction SilentlyContinue
    }

    Context "[ Add-SentinelOneAPIKey ] testing function" {

        It "Should have an alias of [ Set-SentinelOneAPIKey ]" {
            Get-Alias -Name Set-SentinelOneAPIKey | Should -Not -BeNullOrEmpty
        }

        It "Stores the key as a SecureString" {
            Add-SentinelOneAPIKey -ApiKey 'abc123'
            Get-SentinelOneAPIKey | Should -BeOfType [System.Security.SecureString]
        }

        It "Should accept a value from the pipeline" {
            'abc123' | Add-SentinelOneAPIKey
            Get-SentinelOneAPIKey -AsPlainText | Should -Be 'abc123'
        }

        It "Should accept a SecureString" {
            $Secure = ConvertTo-SecureString 'secure123' -AsPlainText -Force
            Add-SentinelOneAPIKey -ApiKeySecureString $Secure
            Get-SentinelOneAPIKey -AsPlainText | Should -Be 'secure123'
        }

        It "Prompts for the key when none is provided" {
            Mock Read-Host -ModuleName $ModuleName { ConvertTo-SecureString 'prompted' -AsPlainText -Force }
            Add-SentinelOneAPIKey
            Get-SentinelOneAPIKey -AsPlainText | Should -Be 'prompted'
        }

        It "Replaces an existing key" {
            Add-SentinelOneAPIKey -ApiKey 'first'
            Add-SentinelOneAPIKey -ApiKey 'second'
            Get-SentinelOneAPIKey -AsPlainText | Should -Be 'second'
        }

    }

    Context "[ Get-SentinelOneAPIKey ] testing function" {

        It "Warns when no key is set" {
            Get-SentinelOneAPIKey -WarningVariable KeyWarning -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            $KeyWarning | Should -Not -BeNullOrEmpty
        }

        It "Returns a SecureString by default" {
            Add-SentinelOneAPIKey -ApiKey 'abc123'
            Get-SentinelOneAPIKey | Should -BeOfType [System.Security.SecureString]
        }

        It "Returns plain text with -AsPlainText" {
            Add-SentinelOneAPIKey -ApiKey 'abc123'
            Get-SentinelOneAPIKey -AsPlainText | Should -BeExactly 'abc123'
        }

    }

    Context "[ Remove-SentinelOneAPIKey ] testing function" {

        It "Removes the key" {
            Add-SentinelOneAPIKey -ApiKey 'abc123'
            Remove-SentinelOneAPIKey
            Get-SentinelOneAPIKey -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Warns when there is nothing to remove" {
            Remove-SentinelOneAPIKey -WarningVariable RemoveWarning -WarningAction SilentlyContinue
            $RemoveWarning | Should -Not -BeNullOrEmpty
        }

        It "Honors -WhatIf" {
            Add-SentinelOneAPIKey -ApiKey 'abc123'
            Remove-SentinelOneAPIKey -WhatIf
            Get-SentinelOneAPIKey -AsPlainText | Should -Be 'abc123'
        }

    }

}

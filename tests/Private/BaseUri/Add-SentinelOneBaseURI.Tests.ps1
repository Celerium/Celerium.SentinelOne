<#
.NOTES
    Copyright 1990-2025 Celerium

    NAME: Add-SentinelOneBaseURI.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Add-SentinelOneBaseURI, Get-SentinelOneBaseURI, & Remove-SentinelOneBaseURI functions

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

Describe "Testing the base uri functions with [ $PesterTestName ]" -Tag @('baseUri') {

    BeforeEach {
        Remove-SentinelOneBaseURI -WarningAction SilentlyContinue
    }

    Context "[ Add-SentinelOneBaseURI ] testing function" {

        It "Should have an alias of [ Set-SentinelOneBaseURI ]" {
            Get-Alias -Name Set-SentinelOneBaseURI | Should -Not -BeNullOrEmpty
        }

        It "Sets the base uri" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Get-SentinelOneBaseURI | Should -Be 'https://example.sentinelone.net'
        }

        It "Should accept a value from the pipeline" {
            'https://example.sentinelone.net' | Add-SentinelOneBaseURI
            Get-SentinelOneBaseURI | Should -Be 'https://example.sentinelone.net'
        }

        It "Removes a trailing slash" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net/'
            Get-SentinelOneBaseURI | Should -Be 'https://example.sentinelone.net'
        }

        It "Only keeps the scheme & host" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net/web/api/v2.1/accounts?limit=1'
            Get-SentinelOneBaseURI | Should -Be 'https://example.sentinelone.net'
        }

        It "Rejects an invalid uri <_>" -ForEach 'http://example.sentinelone.net', 'example.sentinelone.net', 'ftp://example.sentinelone.net', 'not a uri' {
            { Add-SentinelOneBaseURI -BaseUri $_ } | Should -Throw '*not valid*'
            Get-SentinelOneBaseURI -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

    }

    Context "[ Get-SentinelOneBaseURI ] testing function" {

        It "Warns when the base uri is not set" {
            Get-SentinelOneBaseURI -WarningVariable UriWarning -WarningAction SilentlyContinue | Should -BeNullOrEmpty
            $UriWarning | Should -Not -BeNullOrEmpty
        }

        It "Returns the complete api uri with -AndApiUri" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Get-SentinelOneBaseURI -AndApiUri | Should -Be 'https://example.sentinelone.net/web/api/v2.1'
        }

    }

    Context "[ Remove-SentinelOneBaseURI ] testing function" {

        It "Removes the base uri" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Remove-SentinelOneBaseURI
            Get-SentinelOneBaseURI -WarningAction SilentlyContinue | Should -BeNullOrEmpty
        }

        It "Warns when there is nothing to remove" {
            Remove-SentinelOneBaseURI -WarningVariable RemoveWarning -WarningAction SilentlyContinue
            $RemoveWarning | Should -Not -BeNullOrEmpty
        }

        It "Honors -WhatIf" {
            Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
            Remove-SentinelOneBaseURI -WhatIf
            Get-SentinelOneBaseURI | Should -Be 'https://example.sentinelone.net'
        }

    }

}

<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Live.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Optional read-only integration tests against a real SentinelOne console

.DESCRIPTION
    Pester tests that make real GET requests against a SentinelOne console

    These tests are tagged with 'Live' and are excluded by default. They are skipped unless
    all of the following environment variables are set:

        SENTINELONE_BASE_URI    The console url, such as https://usea1-partners.sentinelone.net
        SENTINELONE_API_KEY     An API token for a service user
        SENTINELONE_SITE_NAME   The exact name of the ONE site the tests are allowed to read

    Every request is a GET request that is scoped to the site defined by SENTINELONE_SITE_NAME

.PARAMETER ModuleName
    The name of the local module to import

.PARAMETER Version
    The version of the local module to import

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Allowed values:
        'built', 'notBuilt'

.EXAMPLE
    .\build\Invoke-PesterTests.ps1 -Version 1.1.0 -IncludeTag Live -ExcludeTag Online

    Runs only the live tests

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

BeforeDiscovery {
    $PesterTestName    = (Get-Item -Path $PSCommandPath).Name
    $LiveConfigured     = [bool]($env:SENTINELONE_BASE_URI -and $env:SENTINELONE_API_KEY -and $env:SENTINELONE_SITE_NAME)
}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    if ($env:SENTINELONE_BASE_URI -and $env:SENTINELONE_API_KEY -and $env:SENTINELONE_SITE_NAME) {

        Import-TestModule -ModuleName $ModuleName -Version $Version -BuildTarget $BuildTarget -KeepEnvironment

        $SiteName = $env:SENTINELONE_SITE_NAME
        $Site     = Get-SentinelOneSites -Name $SiteName -Limit 5 -Raw
        $SiteId   = @($Site.data.sites)[0].id

    }

}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

Describe "Testing the live read-only functions of [ $ModuleName ] with [ $PesterTestName ]" -Tag @('Live') -Skip:(-not $LiveConfigured) {

    Context "Authentication & scope" {

        It "The API token is valid" {
            (Test-SentinelOneAPIKey).StatusCode | Should -Be 200
        }

        It "Finds exactly one site with the exact name" {
            $Site.pagination.totalItems | Should -Be 1
            @($Site.data.sites).Count | Should -Be 1
            @($Site.data.sites)[0].name | Should -BeExactly $SiteName
        }

        It "Gets the site by ID" {
            if (-not $SiteId) { Set-ItResult -Skipped -Because 'the site defined by SENTINELONE_SITE_NAME was not found'; return }
            (Get-SentinelOneSitesById -SiteId $SiteId).name | Should -BeExactly $SiteName
        }

    }

    Context "Requests scoped to the site" {

        It "Counts the agents" {

            # Nothing is requested without the site scope
            if (-not $SiteId) { Set-ItResult -Skipped -Because 'the site defined by SENTINELONE_SITE_NAME was not found'; return }
            (Get-SentinelOneAgentsCount -SiteIds $SiteId).total | Should -BeGreaterOrEqual 0
        }

        It "Only returns agents from the site" {

            # Nothing is requested without the site scope
            if (-not $SiteId) { Set-ItResult -Skipped -Because 'the site defined by SENTINELONE_SITE_NAME was not found'; return }
            $Agents = @(Get-SentinelOneAgents -SiteIds $SiteId -Limit 5)
            foreach ($Agent in $Agents) { $Agent.siteId | Should -Be $SiteId }
        }

        It "Returns every agent with -AllResults" {

            # Nothing is requested without the site scope
            if (-not $SiteId) { Set-ItResult -Skipped -Because 'the site defined by SENTINELONE_SITE_NAME was not found'; return }
            $Total  = (Get-SentinelOneAgentsCount -SiteIds $SiteId).total
            # A small page size makes -AllResults request more than one page, at most 4 pages are requested
            $Limit  = [Math]::Min(1000, [Math]::Max(2, [Math]::Ceiling($Total / 3)))
            $Agents = @(Get-SentinelOneAgents -SiteIds $SiteId -Limit $Limit -AllResults)
            $Agents.Count | Should -Be $Total
            ($Agents.id | Select-Object -Unique).Count | Should -Be $Total -Because 'paging should not return duplicates'
        }

        It "Returns the full response with -Raw" {

            # Nothing is requested without the site scope
            if (-not $SiteId) { Set-ItResult -Skipped -Because 'the site defined by SENTINELONE_SITE_NAME was not found'; return }
            $Response = Get-SentinelOneAgents -SiteIds $SiteId -Limit 1 -Raw
            $Response.pagination | Should -Not -BeNullOrEmpty
        }

        It "Gets the threats of the site" {

            # Nothing is requested without the site scope
            if (-not $SiteId) { Set-ItResult -Skipped -Because 'the site defined by SENTINELONE_SITE_NAME was not found'; return }
            { Get-SentinelOneThreats -SiteIds $SiteId -Limit 5 } | Should -Not -Throw
        }

        It "Gets the groups of the site" {

            # Nothing is requested without the site scope
            if (-not $SiteId) { Set-ItResult -Skipped -Because 'the site defined by SENTINELONE_SITE_NAME was not found'; return }
            $Groups = @(Get-SentinelOneGroups -SiteIds $SiteId -Limit 5)
            foreach ($Group in $Groups) { $Group.siteId | Should -Be $SiteId }
        }

    }

}

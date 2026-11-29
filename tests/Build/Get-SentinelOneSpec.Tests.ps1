<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Get-SentinelOneSpec.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the build\Get-SentinelOneSpec.ps1 script

.DESCRIPTION
    Pester tests for the Get-SentinelOneSpec.ps1 script

    No online requests are made, small spec files are used with the -ReferencePath parameter & Invoke-WebRequest is mocked. The tests run
    against a copy of the repository layout in the temp folder so the docs folder of the repository is never changed

.PARAMETER ModuleName
    The name of the local module to import

    Not used by these tests, the parameter exists because every test file receives the same data

.PARAMETER Version
    The version of the local module to import

    Not used by these tests

.PARAMETER BuildTarget
    Which version of the module to run tests against

    Not used by these tests

.LINK
    https://celerium.org

#>

#Requires -Version 5.1
#Requires -Modules @{ ModuleName='Pester'; ModuleVersion='6.0.0' }

[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [string]$ModuleName = 'Celerium.SentinelOne',

    [Parameter(Mandatory = $false)]
    [string]$Version,

    [Parameter(Mandatory = $false)]
    [string]$BuildTarget
)

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name
}

BeforeAll {

    $TestsPath = $PSScriptRoot
    while ($TestsPath -and -not (Test-Path -Path (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1'))) { $TestsPath = Split-Path -Path $TestsPath -Parent }
    . (Join-Path -Path $TestsPath -ChildPath 'TestHelper.ps1')

    $BuildPath = Join-Path -Path (Get-TestRootPath) -ChildPath 'build'

    $RepoPath = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath "Celerium.SentinelOne_GetSpecTest_$([guid]::NewGuid().ToString('N'))"
    New-Item -Path (Join-Path $RepoPath 'build'), (Join-Path $RepoPath 'docs') -ItemType Directory -Force > $null
    Copy-Item -Path (Join-Path $BuildPath 'Get-SentinelOneSpec.ps1'), (Join-Path $BuildPath 'Compare-SentinelOneSpec.ps1') -Destination (Join-Path $RepoPath 'build')

    $GetScript      = Join-Path -Path (Join-Path $RepoPath 'build') -ChildPath 'Get-SentinelOneSpec.ps1'
    $CompareScript  = Join-Path -Path (Join-Path $RepoPath 'build') -ChildPath 'Compare-SentinelOneSpec.ps1'
    $DocsPath       = Join-Path -Path $RepoPath -ChildPath 'docs'

    function New-SpecFile {
        # Creates a small spec file & returns its path
        param ([string]$Name, [string]$SpecVersion = '1.0.0', [string]$Extra = '')

        $Json = '{ "swagger": "2.0", "info": { "title": "S1 MGMT API", "version": "' + $SpecVersion + '" }, "paths": { "/web/api/v2.1/accounts": { "get": { "summary": "Get Accounts' + $Extra + '" } } } }'
        $Path = Join-Path -Path $RepoPath -ChildPath $Name
        [System.IO.File]::WriteAllText($Path, $Json)
        return $Path
    }

}

AfterAll {
    if ($RepoPath -and (Test-Path -Path $RepoPath)) { Remove-Item -Path $RepoPath -Recurse -Force -ErrorAction SilentlyContinue }
}

Describe "Testing the [ Get-SentinelOneSpec ] script with [ $PesterTestName ]" -Tag @('build') {

    Context "File name" {

        It "Saves the spec as {product}-v{version}.json in the docs folder" {
            $Result = & $GetScript -ReferencePath (New-SpecFile -Name 'ref1.json' -SpecVersion '1.0.0')
            $Result.Status | Should -Be 'Created'
            $Result.Path | Should -Be (Join-Path -Path $DocsPath -ChildPath 'SentinelOne-v1.0.0.json')
            $Result.Path | Should -Exist
            $Result.Endpoints | Should -Be 1
        }

        It "Uses the version of the spec in the file name" {
            $Result = & $GetScript -ReferencePath (New-SpecFile -Name 'ref2.json' -SpecVersion '2.3.1')
            (Split-Path -Path $Result.Path -Leaf) | Should -Be 'SentinelOne-v2.3.1.json'
        }

        It "Uses a custom product name" {
            $Result = & $GetScript -ReferencePath (New-SpecFile -Name 'ref3.json') -Product 'Example'
            (Split-Path -Path $Result.Path -Leaf) | Should -Be 'Example-v1.0.0.json'
        }

        It "Does not add a second v to a version that starts with v" {
            $Result = & $GetScript -ReferencePath (New-SpecFile -Name 'ref4v.json' -SpecVersion 'v4.0') -Product 'Prefixed'
            (Split-Path -Path $Result.Path -Leaf) | Should -Be 'Prefixed-v4.0.json'
        }

        It "Replaces characters that are not safe in a file name" {
            $Result = & $GetScript -ReferencePath (New-SpecFile -Name 'ref4.json' -SpecVersion '3.0/beta?') -Product 'Unsafe'
            (Split-Path -Path $Result.Path -Leaf) | Should -Be 'Unsafe-v3.0_beta_.json'
        }

    }

    Context "Existing files" {

        It "Does not change a file that is identical" {
            $Reference = New-SpecFile -Name 'ref5.json' -SpecVersion '5.0.0'
            & $GetScript -ReferencePath $Reference > $null
            $Before = (Get-Item -Path (Join-Path $DocsPath 'SentinelOne-v5.0.0.json')).LastWriteTimeUtc

            $Result = & $GetScript -ReferencePath $Reference

            $Result.Status | Should -Be 'Unchanged'
            $Result.ArchivePath | Should -BeNullOrEmpty
            (Get-Item -Path $Result.Path).LastWriteTimeUtc | Should -Be $Before
        }

        It "Copies a different file with the same name to the archive before it is replaced" {
            & $GetScript -ReferencePath (New-SpecFile -Name 'ref6a.json' -SpecVersion '6.0.0') > $null
            $Original = (Get-FileHash -Path (Join-Path $DocsPath 'SentinelOne-v6.0.0.json')).Hash

            $New    = New-SpecFile -Name 'ref6b.json' -SpecVersion '6.0.0' -Extra ' changed'
            $Result = & $GetScript -ReferencePath $New

            $Result.Status | Should -Be 'Replaced'
            (Get-FileHash -Path $Result.Path).Hash | Should -Be (Get-FileHash -Path $New).Hash
            $Result.ArchivePath | Should -Exist
            (Get-FileHash -Path $Result.ArchivePath).Hash | Should -Be $Original
        }

        It "Does not write anything with -WhatIf" {
            $Reference = New-SpecFile -Name 'ref7.json' -SpecVersion '7.0.0'
            & $GetScript -ReferencePath $Reference -WhatIf > $null
            (Join-Path $DocsPath 'SentinelOne-v7.0.0.json') | Should -Not -Exist
        }

    }

    Context "Validation" {

        It "Throws when the reference file does not exist" {
            { & $GetScript -ReferencePath (Join-Path $RepoPath 'missing.json') } | Should -Throw '*not found*'
        }

        It "Throws when the file is not valid JSON" {
            $Path = Join-Path -Path $RepoPath -ChildPath 'bad.json'
            [System.IO.File]::WriteAllText($Path, '{ "swagger": "2.0", ')
            { & $GetScript -ReferencePath $Path } | Should -Throw '*not valid JSON*'
        }


        It "Throws when an HTML page is returned instead of a spec" {
            $Path = Join-Path -Path $RepoPath -ChildPath 'page.html'
            [System.IO.File]::WriteAllText($Path, '<html>not a spec</html>')
            { & $GetScript -ReferencePath $Path } | Should -Throw
        }

        It "Throws when the file is not an OpenAPI spec" {
            $Path = Join-Path -Path $RepoPath -ChildPath 'notspec.json'
            [System.IO.File]::WriteAllText($Path, '{ "hello": "world" }')
            { & $GetScript -ReferencePath $Path } | Should -Throw '*not an OpenAPI spec*'
        }

        It "Throws when the spec does not have a version" {
            $Path = Join-Path -Path $RepoPath -ChildPath 'noversion.json'
            [System.IO.File]::WriteAllText($Path, '{ "swagger": "2.0", "info": { "title": "x" }, "paths": { "/a": { "get": {} } } }')
            { & $GetScript -ReferencePath $Path } | Should -Throw '*info.version*'
        }

        It "Throws when the spec does not have paths" {
            $Path = Join-Path -Path $RepoPath -ChildPath 'nopaths.json'
            [System.IO.File]::WriteAllText($Path, '{ "swagger": "2.0", "info": { "title": "x", "version": "1.0.0" }, "paths": {} }')
            { & $GetScript -ReferencePath $Path } | Should -Throw '*any paths*'
        }

    }

    Context "Download" {

        It "Sends the API token in the Authorization header" {
            $SavedKey = $env:SENTINELONE_API_KEY
            try {
                $env:SENTINELONE_API_KEY = 'test-token'
                Mock Invoke-WebRequest {
                    [PSCustomObject]@{ StatusCode = 200; RawContentStream = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{ "swagger": "2.0", "info": { "title": "S1 MGMT API", "version": "9.0" }, "paths": { "/a": { "get": {} } } }')) }
                }

                $Result = & $GetScript -Uri 'https://example.sentinelone.net/apidoc/swagger_2_1.json'

                (Split-Path -Path $Result.Path -Leaf) | Should -Be 'SentinelOne-v9.0.json'
                Should -Invoke Invoke-WebRequest -Times 1 -Exactly -ParameterFilter { $Headers['Authorization'] -eq 'ApiToken test-token' -and $Method -eq 'GET' }
            }
            finally { $env:SENTINELONE_API_KEY = $SavedKey }
        }

        It "Uses the spec url of the console defined by SENTINELONE_BASE_URI" {
            $SavedUri = $env:SENTINELONE_BASE_URI
            $SavedKey = $env:SENTINELONE_API_KEY
            try {
                $env:SENTINELONE_BASE_URI = 'https://example.sentinelone.net/web/api/v2.1'
                $env:SENTINELONE_API_KEY  = 'test-token'
                Mock Invoke-WebRequest {
                    [PSCustomObject]@{ StatusCode = 200; RawContentStream = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{ "swagger": "2.0", "info": { "title": "S1 MGMT API", "version": "9.0" }, "paths": { "/a": { "get": {} } } }')) }
                }

                & $GetScript > $null

                Should -Invoke Invoke-WebRequest -Times 1 -Exactly -ParameterFilter { $Uri -eq 'https://example.sentinelone.net/apidoc/swagger_2_1.json' }
            }
            finally { $env:SENTINELONE_BASE_URI = $SavedUri; $env:SENTINELONE_API_KEY = $SavedKey }
        }

    }

    Context "Newest spec" {

        It "Is used by Compare-SentinelOneSpec.ps1 when more than one spec is in the docs folder" {
            # The docs folder now has the SentinelOne-v1.0.0, v2.3.1, v5.0.0, v6.0.0, & v9.0 files, v9.0 is the newest
            $Newest = 'SentinelOne-v9.0.json'
            $Result = & $CompareScript -ReferencePath (Join-Path $DocsPath $Newest)
            (Split-Path -Path $Result.LocalPath -Leaf) | Should -Be $Newest
            $Result.Identical | Should -BeTrue
        }

    }

}

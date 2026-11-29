<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Compare-SentinelOneSpec.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the build\Compare-SentinelOneSpec.ps1 script

.DESCRIPTION
    Pester tests for the Compare-SentinelOneSpec.ps1 script

    No online requests are made, small spec files are compared with the -ReferencePath parameter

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

    $ScriptPath = Join-Path -Path (Join-Path -Path (Get-TestRootPath) -ChildPath 'build') -ChildPath 'Compare-SentinelOneSpec.ps1'

    # A copy of the repository layout so that -UpdateLocal never touches the real spec
    $RepoPath = Join-Path -Path ([System.IO.Path]::GetTempPath()) -ChildPath "Celerium.SentinelOne_SpecTest_$([guid]::NewGuid().ToString('N'))"
    New-Item -Path (Join-Path $RepoPath 'build'), (Join-Path $RepoPath 'docs') -ItemType Directory -Force > $null
    Copy-Item -Path $ScriptPath -Destination (Join-Path $RepoPath 'build')
    $TestScript = Join-Path -Path (Join-Path $RepoPath 'build') -ChildPath 'Compare-SentinelOneSpec.ps1'

    $BaseSpec = @'
{
  "swagger": "2.0",
  "info": { "title": "S1 MGMT API", "version": "2.1" },
  "paths": {
    "/web/api/v2.1/agents": {
      "get": { "summary": "Get Agents", "parameters": [ { "name": "siteIds", "in": "query", "type": "string" } ], "responses": { "200": { "description": "ok" } } },
      "post": { "summary": "Create an agent", "responses": { "200": { "description": "ok" } } }
    },
    "/web/api/v2.1/agents/{agent_id}": {
      "get": { "summary": "Get Agent", "responses": { "200": { "description": "ok" } } }
    }
  },
  "definitions": { "Agent": { "type": "object", "properties": { "id": { "type": "string" } } } }
}
'@

    $LocalPath = Join-Path -Path (Join-Path -Path $RepoPath -ChildPath 'docs') -ChildPath 'SentinelOne-v2.1.json'
    [System.IO.File]::WriteAllText($LocalPath, $BaseSpec)

    function New-ReferenceSpec {
        # Creates a changed copy of the base spec & returns its path
        param ([string]$Name, [scriptblock]$Change)

        $Spec = $BaseSpec | ConvertFrom-Json
        & $Change $Spec
        $Path = Join-Path -Path $RepoPath -ChildPath $Name
        [System.IO.File]::WriteAllText($Path, ($Spec | ConvertTo-Json -Depth 20))
        return $Path
    }

}

AfterAll {
    if ($RepoPath -and (Test-Path -Path $RepoPath)) { Remove-Item -Path $RepoPath -Recurse -Force -ErrorAction SilentlyContinue }
}

Describe "Testing the [ Compare-SentinelOneSpec ] script with [ $PesterTestName ]" -Tag @('build') {

    Context "Identical specs" {

        It "Reports a copy of the spec as identical" {
            $Copy = Join-Path -Path $RepoPath -ChildPath 'copy.json'
            Copy-Item -Path $LocalPath -Destination $Copy
            $Result = & $TestScript -ReferencePath $Copy
            $Result.Identical | Should -BeTrue
            @($Result.AddedEndpoints).Count | Should -Be 0
        }

        It "Reports a spec that only has different formatting as identical" {
            $Reformatted = New-ReferenceSpec -Name 'reformatted.json' -Change { param($S) }
            (Get-FileHash -Path $Reformatted).Hash | Should -Not -Be (Get-FileHash -Path $LocalPath).Hash
            $Result = & $TestScript -ReferencePath $Reformatted
            $Result.Identical | Should -BeTrue
        }

    }

    Context "Different specs" {


        It "Finds an added endpoint" {
            $Path = New-ReferenceSpec -Name 'added.json' -Change { param($S) $S.paths | Add-Member -NotePropertyName '/web/api/v2.1/sites' -NotePropertyValue ([PSCustomObject]@{ get = [PSCustomObject]@{ summary = 'flags' } }) }
            $Result = & $TestScript -ReferencePath $Path
            $Result.Identical | Should -BeFalse
            $Result.AddedEndpoints | Should -Be @('GET /web/api/v2.1/sites')
        }

        It "Finds a removed endpoint" {
            $Path = New-ReferenceSpec -Name 'removed.json' -Change { param($S) $S.paths.PSObject.Properties.Remove('/web/api/v2.1/agents/{agent_id}') }
            $Result = & $TestScript -ReferencePath $Path
            $Result.RemovedEndpoints | Should -Be @('GET /web/api/v2.1/agents/{agent_id}')
        }

        It "Finds a changed endpoint & which part changed" {
            $Path = New-ReferenceSpec -Name 'changed.json' -Change { param($S) $S.paths.'/web/api/v2.1/agents'.get.summary = 'Changed'; $S.paths.'/web/api/v2.1/agents'.get.parameters[0].name = 'groupIds' }
            $Result = & $TestScript -ReferencePath $Path
            @($Result.ChangedEndpoints).Count | Should -Be 1
            $Result.ChangedEndpoints[0].Endpoint | Should -Be 'GET /web/api/v2.1/agents'
            $Result.ChangedEndpoints[0].Changes | Should -Contain 'summary'
            $Result.ChangedEndpoints[0].Changes | Should -Contain 'parameters'
        }

        It "Finds a changed schema" {
            $Path = New-ReferenceSpec -Name 'schema.json' -Change { param($S) $S.definitions.Agent.properties | Add-Member -NotePropertyName 'name' -NotePropertyValue ([PSCustomObject]@{ type = 'string' }) }
            $Result = & $TestScript -ReferencePath $Path
            $Result.ChangedSchemas | Should -Be @('definitions/Agent')
        }

        It "Compares a spec without definitions" {
            $Path = New-ReferenceSpec -Name 'nodefinitions.json' -Change { param($S) $S.PSObject.Properties.Remove('definitions') }
            $Result = & $TestScript -ReferencePath $Path
            $Result.Identical | Should -BeFalse
            $Result.RemovedSchemas | Should -Be @('definitions/Agent')
        }

        It "Compares the components of an OpenAPI 3 spec" {
            $Path = New-ReferenceSpec -Name 'components.json' -Change { param($S) $S | Add-Member -NotePropertyName 'components' -NotePropertyValue ([PSCustomObject]@{ schemas = [PSCustomObject]@{ Site = [PSCustomObject]@{ type = 'object' } } }) }
            $Result = & $TestScript -ReferencePath $Path
            $Result.AddedSchemas | Should -Be @('components/schemas/Site')
        }

        It "Sends the API token in the Authorization header when it downloads the spec" {
            $SavedKey = $env:SENTINELONE_API_KEY
            try {
                $env:SENTINELONE_API_KEY = 'test-token'
                $Bytes = [System.IO.File]::ReadAllBytes($LocalPath)
                Mock Invoke-WebRequest { [PSCustomObject]@{ StatusCode = 200; RawContentStream = [System.IO.MemoryStream]::new($Bytes) } }

                $Result = & $TestScript -Uri 'https://example.sentinelone.net/apidoc/swagger_2_1.json'

                $Result.Identical | Should -BeTrue
                Should -Invoke Invoke-WebRequest -Times 1 -Exactly -ParameterFilter { $Headers['Authorization'] -eq 'ApiToken test-token' -and $Method -eq 'GET' }
            }
            finally { $env:SENTINELONE_API_KEY = $SavedKey }
        }

        It "Throws with -FailOnDifference" {
            $Path = New-ReferenceSpec -Name 'fail.json' -Change { param($S) $S.paths.PSObject.Properties.Remove('/web/api/v2.1/agents/{agent_id}') }
            { & $TestScript -ReferencePath $Path -FailOnDifference } | Should -Throw '*different*'
        }

        It "Throws when the reference spec does not exist" {
            { & $TestScript -ReferencePath (Join-Path $RepoPath 'missing.json') } | Should -Throw '*not found*'
        }

    }

    Context "Updating the local spec" {

        It "Does not change anything with -WhatIf" {
            $Before = (Get-FileHash -Path $LocalPath).Hash
            $Path = New-ReferenceSpec -Name 'whatif.json' -Change { param($S) $S.paths.PSObject.Properties.Remove('/web/api/v2.1/agents/{agent_id}') }
            & $TestScript -ReferencePath $Path -UpdateLocal -WhatIf > $null
            (Get-FileHash -Path $LocalPath).Hash | Should -Be $Before
        }

        It "Replaces the local spec & copies the old spec to the archive" {
            $Before = (Get-FileHash -Path $LocalPath).Hash
            $Path = New-ReferenceSpec -Name 'update.json' -Change { param($S) $S.paths.PSObject.Properties.Remove('/web/api/v2.1/agents/{agent_id}') }

            $Result = & $TestScript -ReferencePath $Path -UpdateLocal

            $Result.Updated | Should -BeTrue
            (Get-FileHash -Path $LocalPath).Hash | Should -Be (Get-FileHash -Path $Path).Hash
            $Result.ArchivePath | Should -Exist
            (Get-FileHash -Path $Result.ArchivePath).Hash | Should -Be $Before
        }

        It "Does not touch the spec of the repository" {
            $RealSpec = Get-TestSpecPath
            $RealSpec | Should -Exist
            (Get-Item -Path $RealSpec).Length | Should -BeGreaterThan 50000
        }

    }

}

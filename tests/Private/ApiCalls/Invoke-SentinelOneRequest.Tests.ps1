<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: Invoke-SentinelOneRequest.Tests.ps1
    Type: PowerShell

.SYNOPSIS
    Pester tests for the Invoke-SentinelOneRequest function

.DESCRIPTION
    Pester tests for the Invoke-SentinelOneRequest function

    No real API calls are made, Invoke-WebRequest is mocked in every test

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
    Add-FakeHttpException

    Add-SentinelOneBaseURI -BaseUri 'https://example.sentinelone.net'
    Add-SentinelOneAPIKey -ApiKey 'test-token'

    Mock Start-Sleep -ModuleName $ModuleName {}

    # Safety net so that a test without its own mock can never make a real request
    Mock Invoke-WebRequest -ModuleName $ModuleName { throw 'Unexpected un-mocked request' }
}

AfterAll {
    Remove-TestModule -ModuleName $ModuleName
}

BeforeDiscovery {
    $PesterTestName = (Get-Item -Path $PSCommandPath).Name
    $CommandName = $PesterTestName -replace '.Tests.ps1',''
}

Describe "Testing [ $CommandName ] function with [ $PesterTestName ]" -Tag @('apiCalls') {

    Context "[ $CommandName ] write requests" {

        BeforeEach {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"data":{"affected":1},"pagination":{"nextCursor":"MORE"}}'))
                }
            }
        }

        It "Exposes every method" {
            $Attribute = (Get-Command Invoke-SentinelOneRequest).Parameters['Method'].Attributes | Where-Object { $_ -is [System.Management.Automation.ValidateSetAttribute] }
            $Attribute.ValidValues | Should -Be @('GET', 'POST', 'PUT', 'PATCH', 'DELETE')
        }

        It "Sends the [ <_> ] method with the body & query string" -ForEach 'POST', 'PUT', 'PATCH', 'DELETE' {
            Invoke-SentinelOneRequest -Method $_ -ResourceURI '/web/api/v2.1/example' -UriFilter @{ siteIds = '1' } -Data @{ a = 1 } > $null

            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Method -eq $_ -and $Uri.AbsoluteUri -eq 'https://example.sentinelone.net/web/api/v2.1/example?siteIds=1' -and $Body -eq '{"a":1}' -and $ContentType -like 'application/json*'
            }
        }

        It "Sends a JSON string body as is" {
            Invoke-SentinelOneRequest -Method PUT -ResourceURI '/web/api/v2.1/example' -Data '{"x":[1,2]}' > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Body -eq '{"x":[1,2]}' }
        }

        It "Never retries a write request" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $Ex = [FakeHttpException]::new('unavailable')
                $Ex.Response = [PSCustomObject]@{ StatusCode = 503; Headers = @{} }
                throw $Ex
            }
            { Invoke-SentinelOneRequest -Method POST -ResourceURI '/web/api/v2.1/example' -WarningAction SilentlyContinue } | Should -Throw '*503*'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Ignores -AllResults for a write request" {
            Invoke-SentinelOneRequest -Method POST -ResourceURI '/web/api/v2.1/example' -AllResults > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
        }

    }

    Context "[ $CommandName ] request building" {

        BeforeEach {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"data":[{"id":"1"},{"id":"2"}],"pagination":{"totalItems":2,"nextCursor":null}}'))
                }
            }
        }

        It "Throws when the base uri or API token are not set" {
            Remove-SentinelOneAPIKey -WarningAction SilentlyContinue
            { Invoke-SentinelOneRequest -ResourceURI '/web/api/v2.1/accounts' } | Should -Throw '*Add-SentinelOneAPIKey*'
            Add-SentinelOneAPIKey -ApiKey 'test-token'
        }

        It "Sends a GET request with the API token & query string" {
            Invoke-SentinelOneRequest -ResourceURI '/web/api/v2.1/accounts' -UriFilter @{ limit = 5; siteIds = 'abc' } > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Method -eq 'GET' -and
                $Uri -eq 'https://example.sentinelone.net/web/api/v2.1/accounts?limit=5&siteIds=abc' -and
                $Headers['Authorization'] -eq 'ApiToken test-token'
            }
        }

        It "Adds a missing leading slash to the resource uri" {
            Invoke-SentinelOneRequest -ResourceURI 'web/api/v2.1/accounts' > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Uri -eq 'https://example.sentinelone.net/web/api/v2.1/accounts' }
        }

        It "Sends additional headers but never overwrites the Authorization header" {
            Invoke-SentinelOneRequest -ResourceURI '/x' -Headers @{ 'X-Custom' = 'yes'; 'Authorization' = 'bad' } > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter {
                $Headers['X-Custom'] -eq 'yes' -and $Headers['Authorization'] -eq 'ApiToken test-token'
            }
        }

        It "Sends the data parameter as a JSON body" {
            Invoke-SentinelOneRequest -ResourceURI '/x' -Data @('a', 'b') > $null
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Body -eq '["a","b"]' -and $Method -eq 'GET' }
        }

        It "Does not store the API token in the debug variable" {
            Invoke-SentinelOneRequest -ResourceURI '/x' > $null
            $Global:Invoke_SentinelOneRequest_Parameters.Headers['Authorization'] | Should -Be 'ApiToken *******'
            ($Global:Invoke_SentinelOneRequest_Parameters | ConvertTo-Json -Depth 4) | Should -Not -Match 'test-token'
        }

    }

    Context "[ $CommandName ] response handling" {

        BeforeEach {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"data":[{"id":"1"},{"id":"2"}],"pagination":{"totalItems":2,"nextCursor":null}}'))
                }
            }
        }

        It "Returns only the data by default" {
            $Result = @(Invoke-SentinelOneRequest -ResourceURI '/x')
            $Result.Count | Should -Be 2
            $Result[0].id | Should -Be '1'
        }

        It "Returns the full response with -Raw" {
            $Result = Invoke-SentinelOneRequest -ResourceURI '/x' -Raw
            $Result.pagination.totalItems | Should -Be 2
            @($Result.data).Count | Should -Be 2
        }

        It "Returns a single data object" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"data":{"total":25}}'))
                }
            }
            (Invoke-SentinelOneRequest -ResourceURI '/x').total | Should -Be 25
        }

        It "Returns text responses as a string" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'text/csv' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes("id,name`n1,test"))
                }
            }
            $Result = Invoke-SentinelOneRequest -ResourceURI '/x'
            $Result | Should -BeOfType [string]
            $Result | Should -Match 'id,name'
        }

        It "Decodes non ASCII characters as UTF-8" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"data":{"name":"Caf' + [char]0x00E9 + '"}}'))
                }
            }
            (Invoke-SentinelOneRequest -ResourceURI '/x').name | Should -Be ('Caf' + [char]0x00E9)
        }

        It "Returns the items of an array response" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{ StatusCode = 200; Headers = @{ 'Content-Type' = 'application/json' }; RawContentStream = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('[{"id":"1"},{"id":"2"}]')) }
            }
            @(Invoke-SentinelOneRequest -ResourceURI '/x').Count | Should -Be 2
        }

        It "Returns an array response with one item" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{ StatusCode = 200; Headers = @{ 'Content-Type' = 'application/json' }; RawContentStream = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('[{"id":"1"}]')) }
            }
            $Result = @(Invoke-SentinelOneRequest -ResourceURI '/x')
            $Result.Count | Should -Be 1
            $Result[0].id | Should -Be '1'
        }

        It "Returns nothing for an empty array response" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{ StatusCode = 200; Headers = @{ 'Content-Type' = 'application/json' }; RawContentStream = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('[]')) }
            }
            @(Invoke-SentinelOneRequest -ResourceURI '/x').Count | Should -Be 0
        }

        It "Returns an empty object for an empty response" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{ StatusCode = 200; Headers = @{ 'Content-Type' = 'application/json' }; RawContentStream = [System.IO.MemoryStream]::new([byte[]]@()) }
            }
            $Result = Invoke-SentinelOneRequest -ResourceURI '/x'
            $Result | Should -BeOfType [System.Management.Automation.PSCustomObject]
            @($Result.PSObject.Properties).Count | Should -Be 0
        }

        It "Returns binary data as a byte array" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{ StatusCode = 200; Headers = @{ 'Content-Type' = 'application/octet-stream' }; RawContentStream = [System.IO.MemoryStream]::new([byte[]]@(80, 75, 3, 4, 0, 255)) }
            }
            $Result = Invoke-SentinelOneRequest -ResourceURI '/x'
            $Result.GetType().FullName | Should -Be 'System.Byte[]'
            $Result.Length | Should -Be 6
            $Result[5] | Should -Be 255
        }

        It "Saves the response to a file with -OutFile" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{ StatusCode = 200; Headers = @{ 'Content-Type' = 'application/octet-stream' }; RawContentStream = [System.IO.MemoryStream]::new([byte[]]@(1, 2, 3)) }
            }
            $File   = Join-Path -Path $TestDrive -ChildPath 'download.bin'
            $Result = Invoke-SentinelOneRequest -ResourceURI '/x' -OutFile $File
            $Result.FullName | Should -Be (Get-Item -LiteralPath $File).FullName
            [System.IO.File]::ReadAllBytes($File) | Should -Be @(1, 2, 3)
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Headers['Accept'] -eq '*/*' }
        }

    }

    Context "[ $CommandName ] pagination" {

        BeforeEach {
            # The second page is only returned when the cursor is sent
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"data":[{"id":"1"},{"id":"2"}],"pagination":{"totalItems":3,"nextCursor":"NEXT=="}}'))
                }
            }
            Mock Invoke-WebRequest -ModuleName $ModuleName -ParameterFilter { $Uri -match 'cursor=NEXT' } {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"data":[{"id":"3"}],"pagination":{"totalItems":3,"nextCursor":null}}'))
                }
            }
        }

        It "Returns only the first page by default" {
            @(Invoke-SentinelOneRequest -ResourceURI '/x' -UriFilter @{ limit = 2 }).Count | Should -Be 2
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Follows the cursor with -AllResults" {
            $Result = @(Invoke-SentinelOneRequest -ResourceURI '/x' -UriFilter @{ limit = 2 } -AllResults)
            $Result.Count | Should -Be 3
            $Result.id | Should -Be @('1', '2', '3')
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 2 -Exactly
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly -ParameterFilter { $Uri.AbsoluteUri -match 'cursor=NEXT%3D%3D' }
        }

        It "Returns combined data & pagination with -AllResults -Raw" {
            $Result = Invoke-SentinelOneRequest -ResourceURI '/x' -AllResults -Raw
            @($Result.data).Count | Should -Be 3
            $Result.pagination.nextCursor | Should -BeNullOrEmpty
        }

        It "Stops when the API returns the same cursor again" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"data":[{"id":"1"}],"pagination":{"totalItems":9,"nextCursor":"LOOP"}}'))
                }
            }
            @(Invoke-SentinelOneRequest -ResourceURI '/x' -AllResults).Count | Should -Be 2
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 2 -Exactly
        }

    }

    Context "[ $CommandName ] error handling" {

        It "Does not retry a [ <Status> ] response" -ForEach @(
            @{ Status = 400 }, @{ Status = 401 }, @{ Status = 403 }, @{ Status = 404 }
        ) {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $Ex = [FakeHttpException]::new('failure')
                $Ex.Response = [PSCustomObject]@{ StatusCode = [int]($Uri -replace '.*status=', ''); Headers = @{} }
                throw $Ex
            }
            { Invoke-SentinelOneRequest -ResourceURI '/x' -UriFilter @{ status = $Status } -WarningAction SilentlyContinue } | Should -Throw "*[ $Status ]*"
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 1 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -Times 0 -Exactly
        }

        It "Retries a 503 response & then succeeds" {
            InModuleScope $ModuleName { $script:S1TestAttempt = 0 }
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $script:S1TestAttempt++
                if ($script:S1TestAttempt -lt 2) {
                    $Ex = [FakeHttpException]::new('unavailable')
                    $Ex.Response = [PSCustomObject]@{ StatusCode = 503; Headers = @{} }
                    throw $Ex
                }
                [PSCustomObject]@{
                    StatusCode          = 200
                    Headers             = @{ 'Content-Type' = 'application/json' }
                    RawContentStream    = [System.IO.MemoryStream]::new([System.Text.Encoding]::UTF8.GetBytes('{"data":{"ok":true}}'))
                }
            }
            (Invoke-SentinelOneRequest -ResourceURI '/x' -WarningAction SilentlyContinue).ok | Should -BeTrue
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 2 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -Times 1 -Exactly
        }

        It "Honors the Retry-After header when rate limited" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $Ex = [FakeHttpException]::new('rate limited')
                $Ex.Response = [PSCustomObject]@{ StatusCode = 429; Headers = @{ 'Retry-After' = '7' } }
                throw $Ex
            }
            { Invoke-SentinelOneRequest -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw '*Maximum retry attempts*'
            Should -Invoke Invoke-WebRequest -ModuleName $ModuleName -Times 3 -Exactly
            Should -Invoke Start-Sleep -ModuleName $ModuleName -ParameterFilter { $Seconds -eq 7 } -Times 2 -Exactly
        }

        It "Uses the API error detail in the exception message" {
            Mock Invoke-WebRequest -ModuleName $ModuleName {
                $Ex = [FakeHttpException]::new('failure')
                $Ex.Response = [PSCustomObject]@{ StatusCode = 400; Headers = @{} }
                $Record = [System.Management.Automation.ErrorRecord]::new($Ex, 'ApiError', [System.Management.Automation.ErrorCategory]::InvalidOperation, $null)
                $Record.ErrorDetails = [System.Management.Automation.ErrorDetails]::new('{"errors":[{"code":4000010,"title":"Invalid user input","detail":"limit is too large"}]}')
                throw $Record
            }
            { Invoke-SentinelOneRequest -ResourceURI '/x' -WarningAction SilentlyContinue } | Should -Throw '*limit is too large*'
        }

    }

}

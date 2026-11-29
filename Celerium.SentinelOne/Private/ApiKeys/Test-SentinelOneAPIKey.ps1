function Test-SentinelOneAPIKey {
<#
    .SYNOPSIS
        Test the SentinelOne API token

    .DESCRIPTION
        The Test-SentinelOneAPIKey cmdlet tests the base URI & API token that
        are defined by the Add-SentinelOneBaseURI & Add-SentinelOneAPIKey cmdlets

        Helpful when needing to validate general functionality or when using
        RMM deployment tools

        The test makes a single GET request to the /user endpoint which only
        returns the user that owns the API token

    .PARAMETER BaseUri
        Define the base URI for the SentinelOne API connection
        using SentinelOne's URI or a custom URI

        By default the value used is the one defined by the
        Add-SentinelOneBaseURI function

    .EXAMPLE
        Test-SentinelOneAPIKey

        Tests the base URI & API token that are defined by the
        Add-SentinelOneBaseURI & Add-SentinelOneAPIKey cmdlets

    .EXAMPLE
        Test-SentinelOneAPIKey -BaseUri https://myapi.gateway.celerium.org

        Tests the defined base URI & API token that was defined by
        the Add-SentinelOneAPIKey cmdlet

        The full test uri in this example is:
            https://myapi.gateway.celerium.org/web/api/v2.1/user

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Test-SentinelOneAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'Test')]
    [Alias('Test-S1APIKey')]
    Param (
        [parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$BaseUri = $SentinelOneModuleBaseUri
    )

    begin { $ResourceUri = '/web/api/v2.1/user' }

    process {

        if ([bool]$BaseUri -eq $false -or [bool](Get-SentinelOneAPIKey -WarningAction SilentlyContinue) -eq $false) {
            Write-Error "The BaseUri and or API token are not set. Please run the Add-SentinelOneAPIKey & Add-SentinelOneBaseURI cmdlets before running this function"
            return
        }

        $TargetUri = $BaseUri.TrimEnd('/') + $ResourceUri
        Write-Verbose "Testing API token against [ $TargetUri ]"

        try {

            $Headers = @{
                'Authorization' = "ApiToken $(Get-SentinelOneAPIKey -AsPlainText)"
                'Accept'        = 'application/json'
            }

            $Parameters = @{
                'Method'            = 'GET'
                'Uri'               = $TargetUri
                'Headers'           = $Headers
                'UserAgent'         = $SentinelOneModuleUserAgent
                'UseBasicParsing'   = $true
            }

            $RestOutput = Invoke-WebRequest @Parameters -ErrorAction Stop

        }
        catch {

            # Windows PowerShell exposes StatusDescription, PowerShell Core exposes ReasonPhrase
            $Description = if ($PSEdition -eq 'Desktop') { $_.Exception.Response.StatusDescription } else { $_.Exception.Response.ReasonPhrase }

            [PSCustomObject]@{
                Method              = 'GET'
                StatusCode          = [int]$_.Exception.Response.StatusCode
                StatusDescription   = $Description
                Message             = $_.Exception.Message
                URI                 = $TargetUri
            }

        }
        finally {
            $Headers = $null
        }

        if ($RestOutput) {

            [PSCustomObject]@{
                StatusCode          = [int]$RestOutput.StatusCode
                StatusDescription   = $RestOutput.StatusDescription
                URI                 = $TargetUri
            }

        }

    }

    end {}

}

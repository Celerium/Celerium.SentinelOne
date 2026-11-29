function Add-SentinelOneAPIKey {
<#
    .SYNOPSIS
        Sets your API token used to authenticate all API calls

    .DESCRIPTION
        The Add-SentinelOneAPIKey cmdlet sets your API token which is used to
        authenticate all API calls made to SentinelOne

        The token is stored in memory as a SecureString

        SentinelOne API tokens can be generated via the SentinelOne web interface
            Settings > Users > Service Users > Actions > Create API Token

        Use a service user that only has the minimum read-only permissions and scope
        that are required

    .PARAMETER ApiKey
        Plain text API token

        If not defined the cmdlet will prompt you to enter the API token which
        will be stored as a SecureString

    .PARAMETER ApiKeySecureString
        Input a SecureString object containing the API token

    .EXAMPLE
        Add-SentinelOneAPIKey

        Prompts to enter in the API token which will be stored as a SecureString

    .EXAMPLE
        Add-SentinelOneAPIKey -ApiKey '12345'

        Converts the string to a SecureString and stores it in the global variable

    .EXAMPLE
        '12345' | Add-SentinelOneAPIKey

        The API token is passed in from the pipeline

    .EXAMPLE
        Add-SentinelOneAPIKey -ApiKeySecureString (Read-Host -AsSecureString)

        Stores an existing SecureString object

    .NOTES
        N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Internal/Add-SentinelOneAPIKey.html
#>

    [CmdletBinding(DefaultParameterSetName = 'AsPlainText')]
    [Alias('Set-SentinelOneAPIKey', 'Add-S1APIKey', 'Set-S1APIKey')]
    Param (
        [Parameter(Mandatory = $false, ValueFromPipeline = $true, ParameterSetName = 'AsPlainText')]
        [AllowEmptyString()]
        [string]$ApiKey,

        [Parameter(Mandatory = $true, ParameterSetName = 'AsSecureString')]
        [ValidateNotNullOrEmpty()]
        [securestring]$ApiKeySecureString
    )

    begin {}

    process {

        switch ($PSCmdlet.ParameterSetName) {

            'AsPlainText'       {
                if ($ApiKey) {
                    $SecureString = ConvertTo-SecureString $ApiKey -AsPlainText -Force
                }
                else {
                    $SecureString = Read-Host -Prompt 'Please enter your API token' -AsSecureString
                }
            }

            'AsSecureString'    { $SecureString = $ApiKeySecureString }

        }

        Set-Variable -Name 'SentinelOneModuleApiSecretKey' -Value $SecureString -Option ReadOnly -Scope Global -Force

    }

    end {}

}

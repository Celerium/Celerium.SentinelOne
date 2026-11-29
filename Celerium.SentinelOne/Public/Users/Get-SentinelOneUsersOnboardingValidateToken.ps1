function Get-SentinelOneUsersOnboardingValidateToken {
<#
    .SYNOPSIS
        Validate Verification Token

    .DESCRIPTION
        The Get-SentinelOneUsersOnboardingValidateToken cmdlet invokes the GET method of the /web/api/v2.1/users/onboarding/validate-token endpoint (Validate Verification Token)

        When a new user verifies their email, the Management gets a token. Use this command to validate the token.

    .PARAMETER Token
        Verification token

    .PARAMETER ResetPasswordFlow
        Reset password flow

        Default value: False

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUsersOnboardingValidateToken -Token 'Example'

        Returns the result of the /web/api/v2.1/users/onboarding/validate-token endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/users/onboarding/validate-token
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersOnboardingValidateToken.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UsersOnboardingValidateToken')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Token,

        [Parameter(Mandatory = $false)]
        [bool]$ResetPasswordFlow,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/users/onboarding/validate-token"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

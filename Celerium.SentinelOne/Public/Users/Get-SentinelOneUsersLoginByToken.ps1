function Get-SentinelOneUsersLoginByToken {
<#
    .SYNOPSIS
        Login by Token

    .DESCRIPTION
        The Get-SentinelOneUsersLoginByToken cmdlet invokes the GET method of the /web/api/v2.1/users/login/by-token endpoint (Login by Token)

        Log in with user token.

    .PARAMETER Token
        User token. Example: "bfd9070c1afa88516d3cdfd722e62fe433e42bad6bb14da27088140ad785585f8582adaccd56fb69".

    .PARAMETER RemovedSavedScope
        Removed saved scope

    .PARAMETER RedirectTo
        Relative url to redirect to

    .PARAMETER RedirectToParams
        Query params for the redirect to, without '?' prefix

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUsersLoginByToken -Token 'Example'

        Returns the result of the /web/api/v2.1/users/login/by-token endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/users/login/by-token
        Required permissions : N/A

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersLoginByToken.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UsersLoginByToken')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Token,

        [Parameter(Mandatory = $false)]
        [string]$RemovedSavedScope,

        [Parameter(Mandatory = $false)]
        [string]$RedirectTo,

        [Parameter(Mandatory = $false)]
        [string]$RedirectToParams,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/users/login/by-token"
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

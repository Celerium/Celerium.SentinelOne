function Get-SentinelOneUsersLoginSsoSaml2 {
<#
    .SYNOPSIS
        Redirect to SSO

    .DESCRIPTION
        The Get-SentinelOneUsersLoginSsoSaml2 cmdlet invokes the GET method of the /web/api/v2.1/users/login/sso-saml2 endpoint (Redirect to SSO)

        If SSO is enabled for a deployment or scope, and a user attempts to log in with name and password, this command redirects the login to SSO.

    .PARAMETER Email
        Email address of the user trying to log in. Example: "me@sentinelone.com".

    .PARAMETER ScopeId
        The scope the desired SSO IdP is configured on. email is irrelevant when using scope_id. If both are provided, email is ignored. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUsersLoginSsoSaml2

        Returns the result of the /web/api/v2.1/users/login/sso-saml2 endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/users/login/sso-saml2
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersLoginSsoSaml2.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UsersLoginSsoSaml2')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Email,

        [Parameter(Mandatory = $false)]
        [string]$ScopeId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/users/login/sso-saml2"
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

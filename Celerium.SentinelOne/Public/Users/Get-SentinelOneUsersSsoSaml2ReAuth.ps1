function Get-SentinelOneUsersSsoSaml2ReAuth {
<#
    .SYNOPSIS
        Redirect to SSO for re-authentication

    .DESCRIPTION
        The Get-SentinelOneUsersSsoSaml2ReAuth cmdlet invokes the GET method of the /web/api/v2.1/users/sso-saml2/re-auth endpoint (Redirect to SSO for re-authentication)

        Initiates re-authentication with user's identity provider.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUsersSsoSaml2ReAuth

        Returns the result of the /web/api/v2.1/users/sso-saml2/re-auth endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/users/sso-saml2/re-auth
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersSsoSaml2ReAuth.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UsersSsoSaml2ReAuth')]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/users/sso-saml2/re-auth"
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

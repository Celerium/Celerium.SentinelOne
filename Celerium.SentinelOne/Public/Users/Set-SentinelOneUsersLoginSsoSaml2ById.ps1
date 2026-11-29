function Set-SentinelOneUsersLoginSsoSaml2ById {
<#
    .SYNOPSIS
        Auth by SSO

    .DESCRIPTION
        The Set-SentinelOneUsersLoginSsoSaml2ById cmdlet invokes the POST method of the /web/api/v2.1/users/login/sso-saml2/{scope_id} endpoint (Auth by SSO)

        Authenticate a Single Sign-On response over SAML v2 protocol.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ScopeId
        Scope ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUsersLoginSsoSaml2ById -ScopeId '1234567890' -WhatIf

        Shows the POST request to the /web/api/v2.1/users/login/sso-saml2/{scope_id} endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/users/login/sso-saml2/{scope_id}
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneUsersLoginSsoSaml2ById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UsersLoginSsoSaml2ById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'scope_id')]
        [ValidateNotNullOrEmpty()]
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

        $ResourceUri = "/web/api/v2.1/users/login/sso-saml2/$([System.Uri]::EscapeDataString($ScopeId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ScopeId'

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

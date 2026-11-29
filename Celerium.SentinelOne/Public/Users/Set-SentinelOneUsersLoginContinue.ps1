function Set-SentinelOneUsersLoginContinue {
<#
    .SYNOPSIS
        Continue with login due to upcoming password expiration or SSO 2FA setup

    .DESCRIPTION
        The Set-SentinelOneUsersLoginContinue cmdlet invokes the POST method of the /web/api/v2.1/users/login-continue endpoint (Continue with login due to upcoming password expiration or SSO 2FA setup)

        For SSO 2FA setup tokens, allows users to skip setting up the 2FA and proceed with their login.
        Accepts a temporary token from SSO login flow with error code 4010035.

        For password expiration tokens, allows users to decide if they want to change their soon to expire password now or later.
        Users can also choose not to receive the notification again for this password cycle.
        Accepts a temporary token from /users/login with error code 4010093.
        For users eligible to be onboarded to global identity allows to decide if they want to skip and finish their login

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: dontShowAgain, resetPassword, token

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUsersLoginContinue -WhatIf

        Shows the POST request to the /web/api/v2.1/users/login-continue endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/users/login-continue
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneUsersLoginContinue.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UsersLoginContinue')]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/users/login-continue"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

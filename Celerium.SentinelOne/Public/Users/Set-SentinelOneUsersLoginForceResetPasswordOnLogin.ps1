function Set-SentinelOneUsersLoginForceResetPasswordOnLogin {
<#
    .SYNOPSIS
        Reset password on next login

    .DESCRIPTION
        The Set-SentinelOneUsersLoginForceResetPasswordOnLogin cmdlet invokes the POST method of the /web/api/v2.1/users/login/force-reset-password-on-login endpoint (Reset password on next login)

        Force users to reset their password on next login.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
        - filter (object) - Filter
            Properties: apiTokenExpiresAt__between, apiTokenExpiresAt__gt, apiTokenExpiresAt__gte, apiTokenExpiresAt__lt, apiTokenExpiresAt__lte, canGenerateApiToken, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, dateJoined, email, emailReadOnly, emailVerified, email__contains, firstLogin, fullName, fullNameReadOnly, fullName__contains, groupsReadOnly, hasValidApiToken, ids, lastActivation__between, lastActivation__gt, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUsersLoginForceResetPasswordOnLogin -WhatIf

        Shows the POST request to the /web/api/v2.1/users/login/force-reset-password-on-login endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/users/login/force-reset-password-on-login
        Required permissions : Users.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneUsersLoginForceResetPasswordOnLogin.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UsersLoginForceResetPasswordOnLogin')]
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

        $ResourceUri = "/web/api/v2.1/users/login/force-reset-password-on-login"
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

function Set-SentinelOneUsersOnboardingSendVerificationEmail {
<#
    .SYNOPSIS
        Send Verification Email

    .DESCRIPTION
        The Set-SentinelOneUsersOnboardingSendVerificationEmail cmdlet invokes the POST method of the /web/api/v2.1/users/onboarding/send-verification-email endpoint (Send Verification Email)

        Send verification email to users that match the filter. Warning: Active users will be locked out of the Management Console until they verify (unless set_user_password_methods is on)their email. If your Management Console has Onboarding enabled, when you create a new user, the user gets an email invitation. If the user does not respond in time or loses the email, you can send it again. You can send the email invitation to multiple users. Your SMTP server must be correctly configured in Settings > SMTP for the Global scope. Changing the Global SMTP settings requires an Admin role with Global scope or Support.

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
        Set-SentinelOneUsersOnboardingSendVerificationEmail -WhatIf

        Shows the POST request to the /web/api/v2.1/users/onboarding/send-verification-email endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/users/onboarding/send-verification-email
        Required permissions : Users.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneUsersOnboardingSendVerificationEmail.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UsersOnboardingSendVerificationEmail')]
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

        $ResourceUri = "/web/api/v2.1/users/onboarding/send-verification-email"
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

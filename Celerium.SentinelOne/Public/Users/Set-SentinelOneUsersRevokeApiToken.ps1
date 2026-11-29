function Set-SentinelOneUsersRevokeApiToken {
<#
    .SYNOPSIS
        Revoke API Token

    .DESCRIPTION
        The Set-SentinelOneUsersRevokeApiToken cmdlet invokes the POST method of the /web/api/v2.1/users/revoke-api-token endpoint (Revoke API Token)

        Revoke an API token.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: currentPassword, id, twoFaCode

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUsersRevokeApiToken -WhatIf

        Shows the POST request to the /web/api/v2.1/users/revoke-api-token endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/users/revoke-api-token
        Required permissions : N/A
        Optional permissions : Users.revokeOtherUsersApiTokens

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneUsersRevokeApiToken.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UsersRevokeApiToken')]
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

        $ResourceUri = "/web/api/v2.1/users/revoke-api-token"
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

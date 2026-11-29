function Get-SentinelOneUsersApiTokenDetails {
<#
    .SYNOPSIS
        API Token by User ID

    .DESCRIPTION
        The Get-SentinelOneUsersApiTokenDetails cmdlet invokes the GET method of the /web/api/v2.1/users/{user_id}/api-token-details endpoint (API Token by User ID)

        Get the details of the API token generated for a given user.

    .PARAMETER UserId
        User ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUsersApiTokenDetails -UserId '1234567890'

        Returns the result of the /web/api/v2.1/users/{user_id}/api-token-details endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/users/{user_id}/api-token-details
        Required permissions : N/A
        Optional permissions : Users.view

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersApiTokenDetails.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UsersApiTokenDetails')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'user_id')]
        [ValidateNotNullOrEmpty()]
        [string]$UserId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/users/$([System.Uri]::EscapeDataString($UserId))/api-token-details"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'UserId'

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

function Get-SentinelOneUsersRsAuthCheck {
<#
    .SYNOPSIS
        Check Remote Shell Permissions

    .DESCRIPTION
        The Get-SentinelOneUsersRsAuthCheck cmdlet invokes the GET method of the /web/api/v2.1/users/rs-auth-check endpoint (Check Remote Shell Permissions)

        See if the logged in user is allowed to use Remote Shell.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUsersRsAuthCheck

        Returns the result of the /web/api/v2.1/users/rs-auth-check endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/users/rs-auth-check
        Required permissions : Endpoints.remoteShell

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersRsAuthCheck.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UsersRsAuthCheck')]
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

        $ResourceUri = "/web/api/v2.1/users/rs-auth-check"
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

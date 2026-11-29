function Get-SentinelOneUsersTenantAdminAuthCheck {
<#
    .SYNOPSIS
        Check Global User

    .DESCRIPTION
        The Get-SentinelOneUsersTenantAdminAuthCheck cmdlet invokes the GET method of the /web/api/v2.1/users/tenant-admin-auth-check endpoint (Check Global User)

        See if logged in user is a user with the Global scope of access.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUsersTenantAdminAuthCheck

        Returns the result of the /web/api/v2.1/users/tenant-admin-auth-check endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/users/tenant-admin-auth-check
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersTenantAdminAuthCheck.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UsersTenantAdminAuthCheck')]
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

        $ResourceUri = "/web/api/v2.1/users/tenant-admin-auth-check"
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

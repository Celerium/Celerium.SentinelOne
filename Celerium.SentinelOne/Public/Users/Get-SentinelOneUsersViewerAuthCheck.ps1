function Get-SentinelOneUsersViewerAuthCheck {
<#
    .SYNOPSIS
        Check Viewer

    .DESCRIPTION
        The Get-SentinelOneUsersViewerAuthCheck cmdlet invokes the GET method of the /web/api/v2.1/users/viewer-auth-check endpoint (Check Viewer)

        See if the logged in user has only viewer permissions.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUsersViewerAuthCheck

        Returns the result of the /web/api/v2.1/users/viewer-auth-check endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/users/viewer-auth-check
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersViewerAuthCheck.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UsersViewerAuthCheck')]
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

        $ResourceUri = "/web/api/v2.1/users/viewer-auth-check"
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

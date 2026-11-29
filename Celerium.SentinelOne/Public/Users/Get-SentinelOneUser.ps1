function Get-SentinelOneUser {
<#
    .SYNOPSIS
        User by token

    .DESCRIPTION
        The Get-SentinelOneUser cmdlet invokes the GET method of the /web/api/v2.1/user endpoint (User by token)

        Get a user by token.

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUser

        Returns the result of the /web/api/v2.1/user endpoint

    .EXAMPLE
        Get-SentinelOneUser -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/user endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/user
        Required permissions : Users.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUser.html
#>

    [CmdletBinding()]
    [Alias('Get-S1User')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/user"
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

function Get-SentinelOneRbacRole {
<#
    .SYNOPSIS
        Get template for new role

    .DESCRIPTION
        The Get-SentinelOneRbacRole cmdlet invokes the GET method of the /web/api/v2.1/rbac/role endpoint (Get template for new role)

        Get the template for a new role.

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
        Get-SentinelOneRbacRole

        Returns the result of the /web/api/v2.1/rbac/role endpoint

    .EXAMPLE
        Get-SentinelOneRbacRole -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/rbac/role endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/rbac/role
        Required permissions : Roles.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RBAC/Get-SentinelOneRbacRole.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RbacRole')]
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

        $ResourceUri = "/web/api/v2.1/rbac/role"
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

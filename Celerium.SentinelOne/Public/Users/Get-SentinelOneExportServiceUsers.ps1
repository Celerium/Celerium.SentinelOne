function Get-SentinelOneExportServiceUsers {
<#
    .SYNOPSIS
        Export Service Users

    .DESCRIPTION
        The Get-SentinelOneExportServiceUsers cmdlet invokes the GET method of the /web/api/v2.1/export/service-users endpoint (Export Service Users)

        Export Service User data to a CSV, for Service Users that match the filter.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Ids
        List of service user IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Query
        Full text search for fields: full_name, email, description

    .PARAMETER RoleIds
        List of rbac roles to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneExportServiceUsers

        Returns the result of the /web/api/v2.1/export/service-users endpoint

    .EXAMPLE
        Get-SentinelOneExportServiceUsers -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/export/service-users endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/export/service-users
        Required permissions : Service Users.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneExportServiceUsers.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ExportServiceUsers')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string[]]$RoleIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/export/service-users"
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

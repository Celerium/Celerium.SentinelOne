function Get-SentinelOneSettingsActiveDirectoryScopeMapping {
<#
    .SYNOPSIS
        Get AD FQDNs

    .DESCRIPTION
        The Get-SentinelOneSettingsActiveDirectoryScopeMapping cmdlet invokes the GET method of the /web/api/v2.1/settings/active-directory/scope-mapping endpoint (Get AD FQDNs)

        Get the map of Active Directory FQDNs to user roles of the given Sites (use "sites" to get IDs) or Accounts ("accounts").

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSettingsActiveDirectoryScopeMapping

        Returns the result of the /web/api/v2.1/settings/active-directory/scope-mapping endpoint

    .EXAMPLE
        Get-SentinelOneSettingsActiveDirectoryScopeMapping -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/settings/active-directory/scope-mapping endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/settings/active-directory/scope-mapping
        Required permissions : Integrations.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsActiveDirectoryScopeMapping.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SettingsActiveDirectoryScopeMapping')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/settings/active-directory/scope-mapping"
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

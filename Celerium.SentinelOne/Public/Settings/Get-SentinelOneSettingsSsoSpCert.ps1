function Get-SentinelOneSettingsSsoSpCert {
<#
    .SYNOPSIS
        Get SSO Service Provider Certificate

    .DESCRIPTION
        The Get-SentinelOneSettingsSsoSpCert cmdlet invokes the GET method of the /web/api/v2.1/settings/sso/sp-cert endpoint (Get SSO Service Provider Certificate)

        Get the Service Provider Certificate for the Single Sign-On configuration for the given scope.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSettingsSsoSpCert

        Returns the result of the /web/api/v2.1/settings/sso/sp-cert endpoint

    .EXAMPLE
        Get-SentinelOneSettingsSsoSpCert -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/settings/sso/sp-cert endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/settings/sso/sp-cert
        Required permissions : Integrations.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsSsoSpCert.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SettingsSsoSpCert')]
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

        $ResourceUri = "/web/api/v2.1/settings/sso/sp-cert"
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

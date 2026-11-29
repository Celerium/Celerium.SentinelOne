function Get-SentinelOneSettingsSsoSpCertDownload {
<#
    .SYNOPSIS
        Download SSO Service Provider Certificate

    .DESCRIPTION
        The Get-SentinelOneSettingsSsoSpCertDownload cmdlet invokes the GET method of the /web/api/v2.1/settings/sso/sp-cert/download endpoint (Download SSO Service Provider Certificate)

        Download the Service Provider Certificate for the Single Sign-On configuration for the given scope.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSettingsSsoSpCertDownload

        Returns the result of the /web/api/v2.1/settings/sso/sp-cert/download endpoint

    .EXAMPLE
        Get-SentinelOneSettingsSsoSpCertDownload -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/settings/sso/sp-cert/download endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/settings/sso/sp-cert/download
        Required permissions : Integrations.view

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsSsoSpCertDownload.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SettingsSsoSpCertDownload')]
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

        $ResourceUri = "/web/api/v2.1/settings/sso/sp-cert/download"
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

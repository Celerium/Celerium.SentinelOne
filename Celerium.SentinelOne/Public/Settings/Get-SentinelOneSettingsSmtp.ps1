function Get-SentinelOneSettingsSmtp {
<#
    .SYNOPSIS
        Get SMTP Settings

    .DESCRIPTION
        The Get-SentinelOneSettingsSmtp cmdlet invokes the GET method of the /web/api/v2.1/settings/smtp endpoint (Get SMTP Settings)

        Get the SMTP server configuration of the given Sites (to get the IDs, run "sites") or Accounts ("accounts"). The SMTP integration is required to send notifications by email.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSettingsSmtp

        Returns the result of the /web/api/v2.1/settings/smtp endpoint

    .EXAMPLE
        Get-SentinelOneSettingsSmtp -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/settings/smtp endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/settings/smtp
        Required permissions : Integrations.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsSmtp.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SettingsSmtp')]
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

        $ResourceUri = "/web/api/v2.1/settings/smtp"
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

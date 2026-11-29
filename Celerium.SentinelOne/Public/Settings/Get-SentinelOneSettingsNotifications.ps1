function Get-SentinelOneSettingsNotifications {
<#
    .SYNOPSIS
        Get Notification Settings

    .DESCRIPTION
        The Get-SentinelOneSettingsNotifications cmdlet invokes the GET method of the /web/api/v2.1/settings/notifications endpoint (Get Notification Settings)

        Get the notification settings for the given Sites (to get the IDs, run "settings") or Accounts ("accounts").
        The response shows every possible notification and whether it is active and if so, for email or syslog or both. It also shows the ID string for each notification, which can be used in other commands.
        Note: Each notification also shows "sms" which is deprecated.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSettingsNotifications

        Returns the result of the /web/api/v2.1/settings/notifications endpoint

    .EXAMPLE
        Get-SentinelOneSettingsNotifications -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/settings/notifications endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/settings/notifications
        Required permissions : Notifications.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsNotifications.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SettingsNotifications')]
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

        $ResourceUri = "/web/api/v2.1/settings/notifications"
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

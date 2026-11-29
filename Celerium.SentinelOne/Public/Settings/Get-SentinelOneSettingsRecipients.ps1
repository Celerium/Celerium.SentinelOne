function Get-SentinelOneSettingsRecipients {
<#
    .SYNOPSIS
        Get Notification Recipients

    .DESCRIPTION
        The Get-SentinelOneSettingsRecipients cmdlet invokes the GET method of the /web/api/v2.1/settings/recipients endpoint (Get Notification Recipients)

        Get the emails that are configured to receive notifications.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Name
        Name

    .PARAMETER Email
        Email

    .PARAMETER Sms
        Sms

    .PARAMETER Query
        Full text search for fields: name, email, sms

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSettingsRecipients

        Returns the result of the /web/api/v2.1/settings/recipients endpoint

    .EXAMPLE
        Get-SentinelOneSettingsRecipients -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/settings/recipients endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/settings/recipients
        Required permissions : Notifications.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsRecipients.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SettingsRecipients')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string]$Email,

        [Parameter(Mandatory = $false)]
        [string]$Sms,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/settings/recipients"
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

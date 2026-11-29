function Get-SentinelOneApplicationManagementSettings {
<#
    .SYNOPSIS
        Get Application Management Settings

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementSettings cmdlet invokes the GET method of the /web/api/v2.1/application-management/settings endpoint (Get Application Management Settings)

        Get Application Management settings.

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER GroupIds
        Single Group ID to filter by. Example: "225494730938493804".

    .PARAMETER AccountIds
        Single Account ID to filter by. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementSettings

        Returns the result of the /web/api/v2.1/application-management/settings endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementSettings -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/application-management/settings endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/settings
        Required permissions : Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementSettings.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementSettings')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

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

        $ResourceUri = "/web/api/v2.1/application-management/settings"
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

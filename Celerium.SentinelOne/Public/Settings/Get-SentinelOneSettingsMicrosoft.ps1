function Get-SentinelOneSettingsMicrosoft {
<#
    .SYNOPSIS
        Get Microsoft Settings

    .DESCRIPTION
        The Get-SentinelOneSettingsMicrosoft cmdlet invokes the GET method of the /web/api/v2.1/settings/microsoft endpoint (Get Microsoft Settings)

        [DEPRECATED] Gets the Microsoft settings of the Sites or Accounts.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSettingsMicrosoft

        Returns the result of the /web/api/v2.1/settings/microsoft endpoint

    .EXAMPLE
        Get-SentinelOneSettingsMicrosoft -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/settings/microsoft endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/settings/microsoft
        Required permissions : Integrations.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsMicrosoft.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SettingsMicrosoft')]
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

        $ResourceUri = "/web/api/v2.1/settings/microsoft"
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

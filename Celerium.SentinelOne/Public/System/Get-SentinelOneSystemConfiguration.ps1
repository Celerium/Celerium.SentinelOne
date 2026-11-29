function Get-SentinelOneSystemConfiguration {
<#
    .SYNOPSIS
        Get System Config

    .DESCRIPTION
        The Get-SentinelOneSystemConfiguration cmdlet invokes the GET method of the /web/api/v2.1/system/configuration endpoint (Get System Config)

        Get the configuration of your SentinelOne system.
        The response shows basic information of the deployed SKUs and licenses, 2FA, and the Management URL.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSystemConfiguration

        Returns the result of the /web/api/v2.1/system/configuration endpoint

    .EXAMPLE
        Get-SentinelOneSystemConfiguration -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/system/configuration endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/system/configuration
        Required permissions : Configuration.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemConfiguration.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SystemConfiguration')]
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

        $ResourceUri = "/web/api/v2.1/system/configuration"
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

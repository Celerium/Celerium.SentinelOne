function Get-SentinelOneThreatIntelligenceUserConfig {
<#
    .SYNOPSIS
        Get Threat Intelligence user config

    .DESCRIPTION
        The Get-SentinelOneThreatIntelligenceUserConfig cmdlet invokes the GET method of the /web/api/v2.1/threat-intelligence/user-config endpoint (Get Threat Intelligence user config)

        Get the Threat Intelligence user config that match the filter.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "4,2,6,4,1,8,0,3,0,2,1,2,0,7,3,7,6,2".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "4,2,6,4,1,8,0,3,0,2,1,2,0,7,3,7,6,2".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneThreatIntelligenceUserConfig

        Returns the result of the /web/api/v2.1/threat-intelligence/user-config endpoint

    .EXAMPLE
        Get-SentinelOneThreatIntelligenceUserConfig -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/threat-intelligence/user-config endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/threat-intelligence/user-config
        Required permissions : Threat Intelligence.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Get-SentinelOneThreatIntelligenceUserConfig.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ThreatIntelligenceUserConfig')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/threat-intelligence/user-config"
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

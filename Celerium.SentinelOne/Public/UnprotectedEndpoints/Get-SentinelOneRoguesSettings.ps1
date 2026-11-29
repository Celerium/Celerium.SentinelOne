function Get-SentinelOneRoguesSettings {
<#
    .SYNOPSIS
        Get Unprotected Endpoints Discovery Settings

    .DESCRIPTION
        The Get-SentinelOneRoguesSettings cmdlet invokes the GET method of the /web/api/v2.1/rogues/settings endpoint (Get Unprotected Endpoints Discovery Settings)

        Unprotected Endpoints Discovery gives full visibility of all unsecured devices connected to your network. Unprotected Endpoints Discovery scans your corporate environment to identify and manage connected devices, even those not protected by or supported by SentinelOne. Unprotected Endpoints Discovery identifies devices as:
        * UnSecured - End-user computer or laptop, or server, without a SentinelOne Agent.
        When you install Windows Agents with Unprotected Endpoints Discovery, the Agents can become scanners. Selected scanners from networks that you enable for scanning find connected devices with passive and active scan techniques. The scanners send the collected data to Unprotected Endpoints Discovery page on the Management. Unprotected Endpoints Discovery then runs fingerprinting to identify and classify unique devices and to update the Device Inventory Table in the Management Console. With port scanning, it is important that you understand the legal and ethical considerations and that you document an Unprotected Endpoints Discovery plan and implementation. See Legal Considerations and Proper Implementation in the Console Help.
        * minAgentsInNetworkToScan - To help you determine which networks are corporate, Unprotected Endpoints Discovery looks at the number of secured endpoints (Agents) in a network. If there are not enough Agents in a network - set by this parameter value - Unprotected Endpoints Discovery considers the network to be non-corporate and will not scan it.

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRoguesSettings

        Returns the result of the /web/api/v2.1/rogues/settings endpoint

    .EXAMPLE
        Get-SentinelOneRoguesSettings -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/rogues/settings endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/rogues/settings
        Required permissions : Rogues.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/UnprotectedEndpoints/Get-SentinelOneRoguesSettings.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RoguesSettings')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/rogues/settings"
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

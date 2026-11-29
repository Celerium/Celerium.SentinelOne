function Get-SentinelOneRangerSettings {
<#
    .SYNOPSIS
        Get Network Discovery Settings

    .DESCRIPTION
        The Get-SentinelOneRangerSettings cmdlet invokes the GET method of the /web/api/v2.1/ranger/settings endpoint (Get Network Discovery Settings)

        Network Discovery gives full visibility of all devices connected to your network. Network Discovery scans your corporate environment to identify and manage connected devices, even those not protected by or supported by SentinelOne. Network Discovery identifies devices as:
        * Secured - End-user computer or laptop, or server, with a SentinelOne Agent.
        * Unsecured - Endpoint of supported hardware and OS, without an Agent.
        * Unsupported - Hardware or software that are not compatible with the SentinelOne Agent.
        * Unknown - Network Discovery cannot determine if the device is Unsecured or Unsupported.
        When you install Windows Agents with Network Discovery, the Agents can become scanners. Selected scanners from networks that you enable for scanning find connected devices with passive and active scan techniques. The scanners send the collected data to Network Discovery on the Management. Network Discovery then runs fingerprinting to identify and classify unique devices and to update the Device Inventory Table in the Management Console. With port scanning, it is important that you understand the legal and ethical considerations and that you document a Network Discovery plan and implementation. See https://support.sentinelone.com/hc/en-us/articles/360041484913 > Legal Considerations and Proper Implementation.
        Requirements: Network Discovery license, Cloud-based Management (not supported for On-Prem), Global user or Account user with scope access to the Account with a Network Discovery license.
        Use this command to get the Network Discovery Settings for the Account of the given ID (run "accounts" to get an Account ID). The Response shows if Network Discovery is enabled on the Account, the protocols and ports of the scans, and more:
        * minAgentsInNetworkToScan - To help you determine which networks are corporate, Network Discovery looks at the number of secured endpoints (Agents) in a network. If there are not enough Agents in a network - set by this parameter value - Network Discovery considers the network to be non-corporate and will not scan it.
        * scanOnlyLocalSubnets - If false, Network Discovery scans remote subnets that do not have online Network Discovery scanners. This will create network traffic through the corporate firewall (and between different corporate locations), which can impact network performance.
        * usePeriodicSnapshots - A complete scan includes scanner port scanning and Network Discovery AI analysis of the scanner data to update the Device Inventory Snapshot. If this setting is true, Network Discovery runs a new scan on an interval. If snapshotPeriod is shorter, the data is more accurate. If longer, there is better performance.

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRangerSettings

        Returns the result of the /web/api/v2.1/ranger/settings endpoint

    .EXAMPLE
        Get-SentinelOneRangerSettings -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/ranger/settings endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/ranger/settings
        Required permissions : Ranger.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerSettings.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RangerSettings')]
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

        $ResourceUri = "/web/api/v2.1/ranger/settings"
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

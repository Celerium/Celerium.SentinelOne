function Set-SentinelOneRangerSettings {
<#
    .SYNOPSIS
        Update Network Discovery Settings

    .DESCRIPTION
        The Set-SentinelOneRangerSettings cmdlet invokes the PUT method of the /web/api/v2.1/ranger/settings endpoint (Update Network Discovery Settings)

        Change the Network Discovery Settings. Best Practice: Get the current settings before you change them. See: Get Network Discovery Settings.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: accountId, autoEnableNetworks, combineDevices, enabled, icmpScan, mdnsScan, minAgentsInNetworkToScan, multiScanSsdp, networkDecommissionValue, newNetworkInHours, rdnsScan, restrictions, scanOnlyLocalSubnets, scopeId, smbScan, snapshotPeriod, snmpScan, specificPorts, tcpPortScan, tcpPorts, udpPortScan, udpPorts, useFullDnsScan, usePeriodicSnapshots, useSpecificPorts
        - filter (object) - Filter
            Properties: accountIds, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRangerSettings -WhatIf

        Shows the PUT request to the /web/api/v2.1/ranger/settings endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/ranger/settings
        Required permissions : Ranger.manageNetworkDiscoverySettings

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Set-SentinelOneRangerSettings.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RangerSettings')]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/ranger/settings"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

function Set-SentinelOneLocations {
<#
    .SYNOPSIS
        Create Location

    .DESCRIPTION
        The Set-SentinelOneLocations cmdlet invokes the POST method of the /web/api/v2.1/locations endpoint (Create Location)

        Create a location that defines parameters of Agents in a scope filter. Parameters include:
        * ipAddresses - The Agent compares the endpoint active IPv4 or IPv6 addresses to the IP addresses, ranges, and CIDRs defined for the location.
        * dnsServers - The Agent compares the configured DNS servers of the endpoint to the DNS servers defined for the location.
        * dnsLookup - The Agent resolves the FQDN of the endpoint to IPv4 or IPv6 addresses and compares them to the addresses configured in the location setting.
        * networkInterfaces - The Agent determines if the endpoint is connected to the network over a wireless connection. If one connected interface is wireless, the endpoint is considered wireless.
        * serverConnectivity - The Agent reports if it is connected to its Management.
        * registryKeys - The Agent compares the endpoint registry keys in HKEY_LOCAL_MACHINE\SOFTWARE with the registry key of the location definition.
        When you set a location parameter, also set the operator to ALL, NONE, or at least 1.
        The serverConnectivity parameter takes "enabled" (true or false) and "value" (connected or disconnected).
        The networkInterfaces parameter takes "enabled" (true or false) and "value" (wired or wireless).

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Location data
            Properties: description, dnsLookup, dnsServers, ipAddresses, name, networkInterfaces, operator, registryKeys, serverConnectivity
        - filter (object) - Location scope
            Properties: accountIds, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneLocations -WhatIf

        Shows the POST request to the /web/api/v2.1/locations endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/locations
        Required permissions : Locations.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Locations/Set-SentinelOneLocations.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1Locations')]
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

        $ResourceUri = "/web/api/v2.1/locations"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

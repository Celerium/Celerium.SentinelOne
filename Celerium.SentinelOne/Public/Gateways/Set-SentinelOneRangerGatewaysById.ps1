function Set-SentinelOneRangerGatewaysById {
<#
    .SYNOPSIS
        Update Gateway

    .DESCRIPTION
        The Set-SentinelOneRangerGatewaysById cmdlet invokes the PUT method of the /web/api/v2.1/ranger/gateways/{gateway_id} endpoint (Update Gateway)

        Change the Network Discovery scan configuration for a gateway that Network Discovery discovered

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER GatewayId
        Gateway ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: accountId, allowScan, archived, icmpScan, inheritSettings, mdnsScan, multiCastSsdpScan, networkName, rdnsScan, restrictions, scanOnlyLocalSubnets, siteId, smbScan, snmpScan, tcpPortScan, tcpPorts, udpPortScan, udpPorts

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRangerGatewaysById -GatewayId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/ranger/gateways/{gateway_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/ranger/gateways/{gateway_id}
        Required permissions : Ranger.manageDiscoveredNetworks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Gateways/Set-SentinelOneRangerGatewaysById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RangerGatewaysById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'gateway_id')]
        [ValidateNotNullOrEmpty()]
        [string]$GatewayId,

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

        $ResourceUri = "/web/api/v2.1/ranger/gateways/$([System.Uri]::EscapeDataString($GatewayId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'GatewayId', 'Data'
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

function Set-SentinelOneRangerGatewaysUpdate {
<#
    .SYNOPSIS
        Update Gateways

    .DESCRIPTION
        The Set-SentinelOneRangerGatewaysUpdate cmdlet invokes the POST method of the /web/api/v2.1/ranger/gateways/update endpoint (Update Gateways)

        Change the status of filtered gateways discovered by Network Discovery. You can set the archived status, whether the network behind the gateway may be scanned by Network Discovery, and whether Network Discovery will scan only local networks.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: allowScan, archived, inheritSettings, scanOnlyLocalSubnets
        - filter (object) - Filter
            Properties: accountIds, agentPercentage__between, agentPercentage__gt, agentPercentage__gte, agentPercentage__lt, agentPercentage__lte, allowScan, archived, connectedRangers__between, connectedRangers__gt, connectedRangers__gte, connectedRangers__lt, connectedRangers__lte, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, externalIp, externalIp__contains, icmpScan, ids, ip, ip__contains, macAddress, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRangerGatewaysUpdate -WhatIf

        Shows the POST request to the /web/api/v2.1/ranger/gateways/update endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/ranger/gateways/update
        Required permissions : Ranger.manageDiscoveredNetworks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Gateways/Set-SentinelOneRangerGatewaysUpdate.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RangerGatewaysUpdate')]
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

        $ResourceUri = "/web/api/v2.1/ranger/gateways/update"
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

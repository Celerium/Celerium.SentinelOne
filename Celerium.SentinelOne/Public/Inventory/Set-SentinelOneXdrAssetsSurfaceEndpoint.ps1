function Set-SentinelOneXdrAssetsSurfaceEndpoint {
<#
    .SYNOPSIS
        Assets using POST

    .DESCRIPTION
        The Set-SentinelOneXdrAssetsSurfaceEndpoint cmdlet invokes the POST method of the /web/api/v2.1/xdr/assets/surface/endpoint endpoint (Assets using POST)

        POST API to get endpoint assets

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object)
        - filter (object)
            Properties: accountIds, activeCoverage, activeCoverage__nin, adsEnabled, agentAgentVersion, agentAgentVersion__contains, agentAgentVersion__nin, agentAntiTamperingStatus, agentAntiTamperingStatus__nin, agentConfigurableNetworkQuarantine, agentConfigurableNetworkQuarantine__nin, agentConsoleConnectivity, agentConsoleMigrationStatus, agentConsoleMigrationStatus__nin, agentCustomerIdentifier__contains, agentDecommissioned, agentDiskEncryption, agentDiskMetricsFreePercentage__between, agentDiskMetricsFreePercentage__gte, agentDiskMetricsFreePercentage__lte, agentDiskMetricsVolumeType, agentDiskMetricsVolumeType__nin, agentDvConnectivity, agentDvConnectivityLastUpdatedDt__between, agentDvConnectivity__nin, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrAssetsSurfaceEndpoint -WhatIf

        Shows the POST request to the /web/api/v2.1/xdr/assets/surface/endpoint endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/xdr/assets/surface/endpoint
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Set-SentinelOneXdrAssetsSurfaceEndpoint.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrAssetsSurfaceEndpoint')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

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

        $ResourceUri = "/web/api/v2.1/xdr/assets/surface/endpoint"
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

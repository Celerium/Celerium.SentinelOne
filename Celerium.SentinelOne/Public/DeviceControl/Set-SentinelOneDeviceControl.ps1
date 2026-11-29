function Set-SentinelOneDeviceControl {
<#
    .SYNOPSIS
        Create Device Control Rule

    .DESCRIPTION
        The Set-SentinelOneDeviceControl cmdlet invokes the POST method of the /web/api/v2.1/device-control endpoint (Create Device Control Rule)

        Use this command to create a new Device Control rule. These rules allow or block devices, based on device identifiers. Rules apply to a scope: Global (tenant), Account, Site, or Group. To learn details of the fields, see https://support.sentinelone.com/hc/en-us/articles/360023338494.
        Recommended: Before you begin, see Device Control Known Limitations: https://support.sentinelone.com/hc/en-us/articles/360021104114.
        Device Control requires Control SKU. Linux Agents do not support Device Control.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: accessPermission, action, bluetoothAddress, deviceClass, deviceId, deviceInformationServiceInfoKey, deviceInformationServiceInfoValue, deviceName, gattService, interface, manufacturerName, minorClasses, productId, ruleName, ruleType, serviceClass, status, uid, vendorId, version
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneDeviceControl -WhatIf

        Shows the POST request to the /web/api/v2.1/device-control endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/device-control
        Required permissions : Device Control.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Set-SentinelOneDeviceControl.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1DeviceControl')]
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

        $ResourceUri = "/web/api/v2.1/device-control"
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

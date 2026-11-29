function Set-SentinelOneDeviceControlEnable {
<#
    .SYNOPSIS
        Enable/Disable Rules

    .DESCRIPTION
        The Set-SentinelOneDeviceControlEnable cmdlet invokes the PUT method of the /web/api/v2.1/device-control/enable endpoint (Enable/Disable Rules)

        It is best practice to disable a rule rather than delete it. Use this command to change the status of a rule between Enabled and Disabled.
        Note: On Windows, if a USB device is already connected to an endpoint, new rules and rule changes do not affect it. USB rules will apply the next time the device connects to the endpoint. For Windows Bluetooth rules, the device and endpoint must be paired after the SentinelOne Agent that supports Bluetooth is installed or upgraded. If the endpoint and device were already paired before the Agent supported bluetooth, reboot the endpoint to activate the rule, or re-pair the endpoint and device.
        On macOS, changes apply to devices that are already connected to an endpoint.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: status
        - filter (object) - Filter
            Properties: accessPermissions, accountIds, actions, bluetoothAddresses, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, deviceClasses, deviceIds, deviceInformationServiceInfoKeys, deviceNames, gattServices, groupIds, ids, interfaces, manufacturerNames, minorClasses, productIds, query, ruleName, scopes, serviceClasses, siteIds, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneDeviceControlEnable -WhatIf

        Shows the PUT request to the /web/api/v2.1/device-control/enable endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/device-control/enable
        Required permissions : Device Control.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Set-SentinelOneDeviceControlEnable.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1DeviceControlEnable')]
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

        $ResourceUri = "/web/api/v2.1/device-control/enable"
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

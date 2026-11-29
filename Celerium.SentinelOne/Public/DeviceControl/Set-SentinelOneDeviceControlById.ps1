function Set-SentinelOneDeviceControlById {
<#
    .SYNOPSIS
        Update Device Rule

    .DESCRIPTION
        The Set-SentinelOneDeviceControlById cmdlet invokes the PUT method of the /web/api/v2.1/device-control/{rule_id} endpoint (Update Device Rule)

        Change the Device Control rule that matches the filter. To learn more about the fields, see https://support.sentinelone.com/hc/en-us/articles/360023338494.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER RuleId
        Rule ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: accessPermission, action, bluetoothAddress, deviceClass, deviceId, deviceInformationServiceInfoKey, deviceInformationServiceInfoValue, deviceName, gattService, interface, manufacturerName, minorClasses, productId, ruleName, ruleType, serviceClass, status, uid, vendorId, version

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneDeviceControlById -RuleId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/device-control/{rule_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/device-control/{rule_id}
        Required permissions : Device Control.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Set-SentinelOneDeviceControlById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1DeviceControlById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'rule_id')]
        [ValidateNotNullOrEmpty()]
        [string]$RuleId,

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

        $ResourceUri = "/web/api/v2.1/device-control/$([System.Uri]::EscapeDataString($RuleId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'RuleId', 'Data'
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

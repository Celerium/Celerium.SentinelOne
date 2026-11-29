function Set-SentinelOneDeviceControlMoveRules {
<#
    .SYNOPSIS
        Move rules

    .DESCRIPTION
        The Set-SentinelOneDeviceControlMoveRules cmdlet invokes the POST method of the /web/api/v2.1/device-control/move-rules endpoint (Move rules)

        You can move a set of Device Control rules to other Accounts, Sites, or Groups. This command removes the rule from the source and copies to the targets.
        Define the rules to copy with the filters. To get the values for devices, run "unscoped". To get Account IDs, run "accounts". To get Site IDs, run "sites".
        Device Control requires Control SKU. Linux Agents do not support Device Control.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (array) - Data
        - filter (object) - Filter
            Properties: accessPermissions, accountIds, actions, bluetoothAddresses, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, deviceClasses, deviceIds, deviceInformationServiceInfoKeys, deviceNames, gattServices, groupIds, ids, interfaces, manufacturerNames, minorClasses, productIds, query, ruleName, scopes, serviceClasses, siteIds, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneDeviceControlMoveRules -WhatIf

        Shows the POST request to the /web/api/v2.1/device-control/move-rules endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/device-control/move-rules
        Required permissions : N/A
        Optional permissions : Device Control.delete, Device Control.create, Device Control.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Set-SentinelOneDeviceControlMoveRules.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1DeviceControlMoveRules')]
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

        $ResourceUri = "/web/api/v2.1/device-control/move-rules"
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

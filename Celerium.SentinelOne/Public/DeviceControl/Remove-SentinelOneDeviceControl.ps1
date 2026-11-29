function Remove-SentinelOneDeviceControl {
<#
    .SYNOPSIS
        Delete Rules

    .DESCRIPTION
        The Remove-SentinelOneDeviceControl cmdlet invokes the DELETE method of the /web/api/v2.1/device-control endpoint (Delete Rules)

        Delete Device Control rules that match the filter.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filter
            Properties: accessPermissions, accountIds, actions, bluetoothAddresses, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, deviceClasses, deviceIds, deviceInformationServiceInfoKeys, deviceNames, gattServices, groupIds, ids, interfaces, manufacturerNames, minorClasses, productIds, query, ruleName, scopes, serviceClasses, siteIds, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneDeviceControl -WhatIf

        Shows the DELETE request to the /web/api/v2.1/device-control endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/device-control
        Required permissions : Device Control.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Remove-SentinelOneDeviceControl.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1DeviceControl')]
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
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

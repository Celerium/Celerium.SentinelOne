function Get-SentinelOneDeviceControlConfiguration {
<#
    .SYNOPSIS
        Get Configuration

    .DESCRIPTION
        The Get-SentinelOneDeviceControlConfiguration cmdlet invokes the GET method of the /web/api/v2.1/device-control/configuration endpoint (Get Configuration)

        Get Device Control configuration for a given scope.
        To filter the results for a scope:
        * Global - Make sure "tenant" is "true" and no other scope ID is given.
        * Account - Make sure "tenant" is "false" and at least one Account ID is given.
        * Site - Make sure "tenant" is "false" and at least one Site ID is given.<brDevice Control requires Control SKU. It is not supported on Linux.

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDeviceControlConfiguration

        Returns the result of the /web/api/v2.1/device-control/configuration endpoint

    .EXAMPLE
        Get-SentinelOneDeviceControlConfiguration -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/device-control/configuration endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/device-control/configuration
        Required permissions : Device Control.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Get-SentinelOneDeviceControlConfiguration.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DeviceControlConfiguration')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/device-control/configuration"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

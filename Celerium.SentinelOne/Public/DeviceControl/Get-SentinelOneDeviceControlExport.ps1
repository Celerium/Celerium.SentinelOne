function Get-SentinelOneDeviceControlExport {
<#
    .SYNOPSIS
        Export Rules

    .DESCRIPTION
        The Get-SentinelOneDeviceControlExport cmdlet invokes the GET method of the /web/api/v2.1/device-control/export endpoint (Export Rules)

        Export Device Control rules to a CSV file.

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER Query
        A free-text search term, will match applicable attributes.

    .PARAMETER Scopes
        Return only device rules in this scope. Example: "account".

        Allowed values:
        'account', 'site', 'global', 'group'

    .PARAMETER Interfaces
        Return device rules with the filtered interface. Example: "USB".

        Allowed values:
        'USB', 'Bluetooth', 'Thunderbolt', 'SDCard', 'DiskDrive'

    .PARAMETER DeviceClasses
        Return device rules with the filtered device class. Example: "02h".

    .PARAMETER ServiceClasses
        Return device rules with the filtered service class. Example: "02".

    .PARAMETER RuleName
        Return device rules with the filtered rule name.

    .PARAMETER VendorIds
        Return device rules with the filtered vendor id.

    .PARAMETER ProductIds
        Return device rules with the filtered product id. Example: "02".

    .PARAMETER Uids
        Return device rules with the filtered uId.

    .PARAMETER Actions
        Return device rules with the filtered action. Example: "Allow".

        Allowed values:
        'Allow', 'Block'

    .PARAMETER Statuses
        Return device rules with the filtered status. Example: "Enabled".

        Allowed values:
        'Enabled', 'Disabled'

    .PARAMETER CreatedAtLt
        Return device rules created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Return device rules created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Return device rules created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Return device rules created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Return device rules created within this range (inclusive). Example: "1514978764288-1514978999999".

    .PARAMETER Ids
        List of ids to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Versions
        Return device rules with the filtered versions.

    .PARAMETER MinorClasses
        Return device rules with the filtered minor classes.

    .PARAMETER AccessPermissions
        Access permission in. Example: "Read-Only".

        Allowed values:
        'Read-Only', 'Read-Write', 'Not-Applicable'

    .PARAMETER BluetoothAddresses
        Return device rules with the filtered bluetooth addresses.

    .PARAMETER GattServices
        Return device rules with the filtered GATT services.

    .PARAMETER ManufacturerNames
        Return device rules with the filtered manufacturer names.

    .PARAMETER DeviceNames
        Return device rules with the filtered device names.

    .PARAMETER DeviceInformationServiceInfoKeys
        Return device rules with the filtered device information service info keys.

    .PARAMETER DeviceIds
        Return device rules with the filtered device id. Example: "02".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDeviceControlExport

        Returns the result of the /web/api/v2.1/device-control/export endpoint

    .EXAMPLE
        Get-SentinelOneDeviceControlExport -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/device-control/export endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/device-control/export
        Required permissions : Device Control.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Get-SentinelOneDeviceControlExport.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DeviceControlExport')]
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
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('account', 'site', 'global', 'group')]
        [string[]]$Scopes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('USB', 'Bluetooth', 'Thunderbolt', 'SDCard', 'DiskDrive')]
        [string[]]$Interfaces,

        [Parameter(Mandatory = $false)]
        [string[]]$DeviceClasses,

        [Parameter(Mandatory = $false)]
        [string[]]$ServiceClasses,

        [Parameter(Mandatory = $false)]
        [string]$RuleName,

        [Parameter(Mandatory = $false)]
        [string[]]$VendorIds,

        [Parameter(Mandatory = $false)]
        [string[]]$ProductIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Uids,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Allow', 'Block')]
        [string[]]$Actions,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Enabled', 'Disabled')]
        [string[]]$Statuses,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$Versions,

        [Parameter(Mandatory = $false)]
        [string[]]$MinorClasses,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Read-Only', 'Read-Write', 'Not-Applicable')]
        [string[]]$AccessPermissions,

        [Parameter(Mandatory = $false)]
        [string[]]$BluetoothAddresses,

        [Parameter(Mandatory = $false)]
        [string[]]$GattServices,

        [Parameter(Mandatory = $false)]
        [string[]]$ManufacturerNames,

        [Parameter(Mandatory = $false)]
        [string[]]$DeviceNames,

        [Parameter(Mandatory = $false)]
        [string[]]$DeviceInformationServiceInfoKeys,

        [Parameter(Mandatory = $false)]
        [string[]]$DeviceIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/device-control/export"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between' }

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

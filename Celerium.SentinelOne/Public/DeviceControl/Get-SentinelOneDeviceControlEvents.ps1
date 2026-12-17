function Get-SentinelOneDeviceControlEvents {
<#
    .SYNOPSIS
        Get Device Control Events

    .DESCRIPTION
        The Get-SentinelOneDeviceControlEvents cmdlet invokes the GET method of the /web/api/v2.1/device-control/events endpoint (Get Device Control Events)

        Get the data of Device Control events on Windows and macOS endpoints with Device Control-enabled Agents that match the filter.
        Device Control requires Control SKU. Linux Agents do not support Device Control.

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'eventTime', 'eventType', 'agentId'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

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

    .PARAMETER EventTimeGt
        Return events generated after this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER EventTimeLt
        Return events generated before this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER EventTimeGte
        Return events generated after or at this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER EventTimeLte
        Return events generated before or at this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER EventTimeBetween
        Return events created within this range (inclusive). Example: "1514978764288-1514978999999".

    .PARAMETER Ids
        List of IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER EventIds
        List of event IDs to filter by

    .PARAMETER Interfaces
        List of interfaces to filter by. Example: "USB".

        Allowed values:
        'USB', 'Bluetooth', 'Thunderbolt', 'SDCard', 'DiskDrive'

    .PARAMETER DeviceClasses
        List of device classes to filter by. Example: "02h".

    .PARAMETER ServiceClasses
        List of service classes to filter by. Example: "02".

    .PARAMETER VendorIds
        List of vendor IDs to filter by.

    .PARAMETER ProductIds
        List of product IDs to filter by. Example: "02".

    .PARAMETER Uids
        List of uIds to filter by.

    .PARAMETER EventTypes
        List of event types to filter by.

    .PARAMETER AccessPermissions
        Access permission in. Example: "Read-Only".

        Allowed values:
        'Read-Only', 'Read-Write', 'Not-Applicable'

    .PARAMETER AgentIds
        List of agent Ids to filter by

    .PARAMETER DeviceIds
        List of device IDs to filter by

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDeviceControlEvents

        Returns the result of the /web/api/v2.1/device-control/events endpoint

    .EXAMPLE
        Get-SentinelOneDeviceControlEvents -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/device-control/events endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneDeviceControlEvents -AllResults

        Returns every item from the /web/api/v2.1/device-control/events endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/device-control/events
        Required permissions : Device Control.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Get-SentinelOneDeviceControlEvents.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DeviceControlEvents')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'eventTime', 'eventType', 'agentId')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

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
        [Alias('eventTime__gt')]
        [string]$EventTimeGt,

        [Parameter(Mandatory = $false)]
        [Alias('eventTime__lt')]
        [string]$EventTimeLt,

        [Parameter(Mandatory = $false)]
        [Alias('eventTime__gte')]
        [string]$EventTimeGte,

        [Parameter(Mandatory = $false)]
        [Alias('eventTime__lte')]
        [string]$EventTimeLte,

        [Parameter(Mandatory = $false)]
        [Alias('eventTime__between')]
        [string]$EventTimeBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$EventIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('USB', 'Bluetooth', 'Thunderbolt', 'SDCard', 'DiskDrive')]
        [string[]]$Interfaces,

        [Parameter(Mandatory = $false)]
        [string[]]$DeviceClasses,

        [Parameter(Mandatory = $false)]
        [string[]]$ServiceClasses,

        [Parameter(Mandatory = $false)]
        [string[]]$VendorIds,

        [Parameter(Mandatory = $false)]
        [string[]]$ProductIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Uids,

        [Parameter(Mandatory = $false)]
        [string[]]$EventTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Read-Only', 'Read-Write', 'Not-Applicable')]
        [string[]]$AccessPermissions,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentIds,

        [Parameter(Mandatory = $false)]
        [string[]]$DeviceIds,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/device-control/events"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'EventTimeGt' = 'eventTime__gt'; 'EventTimeLt' = 'eventTime__lt'; 'EventTimeGte' = 'eventTime__gte'; 'EventTimeLte' = 'eventTime__lte'; 'EventTimeBetween' = 'eventTime__between' }
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

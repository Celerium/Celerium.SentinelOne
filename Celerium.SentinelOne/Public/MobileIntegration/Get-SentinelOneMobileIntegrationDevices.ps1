function Get-SentinelOneMobileIntegrationDevices {
<#
    .SYNOPSIS
        Devices - Get list of devices for specific scope

    .DESCRIPTION
        The Get-SentinelOneMobileIntegrationDevices cmdlet invokes the GET method of the /web/api/v2.1/mobile-integration/devices endpoint (Devices - Get list of devices for specific scope)

        Devices - Get list devices for specific scope

    .PARAMETER PrivilegesIn
        Include devices only with given privileges. Example: "none".

        Allowed values:
        'none', 'rooted', 'jailbroken'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER ModelContains
        Include devices by models that contain text

    .PARAMETER TrackingId1Contains
        Include devices by external tracking IDs that contain text

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER OsVersionContains
        Include devices by os version that contain text

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER UserContains
        Include devices by users that contain text

    .PARAMETER TrackingId2Contains
        Include devices by another external tracking IDs that contain text

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER PlatformIn
        Include devices only of given platforms. Example: "android".

        Allowed values:
        'android', 'ios', 'chrome_os'

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AppVersionIn
        Include devices with given app versions. Example: "2.5.1.1320".

    .PARAMETER HealthStateIn
        Include devices only with given health state. Example: "normal".

        Allowed values:
        'normal', 'low', 'medium', 'high', 'critical', 'not_activated'

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'appVersion', 'registeredOn', 'lastActiveOn', 'healthState'

    .PARAMETER DeviceIdContains
        Include devices by device IDs that contain text

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneMobileIntegrationDevices

        Returns the result of the /web/api/v2.1/mobile-integration/devices endpoint

    .EXAMPLE
        Get-SentinelOneMobileIntegrationDevices -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/mobile-integration/devices endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneMobileIntegrationDevices -AllResults

        Returns every item from the /web/api/v2.1/mobile-integration/devices endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/mobile-integration/devices
        Required permissions : Mobile Endpoints.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Get-SentinelOneMobileIntegrationDevices.html
#>

    [CmdletBinding()]
    [Alias('Get-S1MobileIntegrationDevices')]
    param (
        [Parameter(Mandatory = $false)]
        [Alias('privileges__in')]
        [ValidateSet('none', 'rooted', 'jailbroken')]
        [string[]]$PrivilegesIn,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [Alias('model__contains')]
        [string]$ModelContains,

        [Parameter(Mandatory = $false)]
        [Alias('trackingId1__contains')]
        [string]$TrackingId1Contains,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [Alias('osVersion__contains')]
        [string]$OsVersionContains,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [Alias('user__contains')]
        [string]$UserContains,

        [Parameter(Mandatory = $false)]
        [Alias('trackingId2__contains')]
        [string]$TrackingId2Contains,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [Alias('platform__in')]
        [ValidateSet('android', 'ios', 'chrome_os')]
        [string[]]$PlatformIn,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [Alias('appVersion__in')]
        [string[]]$AppVersionIn,

        [Parameter(Mandatory = $false)]
        [Alias('healthState__in')]
        [ValidateSet('normal', 'low', 'medium', 'high', 'critical', 'not_activated')]
        [string[]]$HealthStateIn,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'appVersion', 'registeredOn', 'lastActiveOn', 'healthState')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [Alias('deviceId__contains')]
        [string]$DeviceIdContains,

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

        $ResourceUri = "/web/api/v2.1/mobile-integration/devices"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'PrivilegesIn' = 'privileges__in'; 'ModelContains' = 'model__contains'; 'TrackingId1Contains' = 'trackingId1__contains'; 'OsVersionContains' = 'osVersion__contains'; 'UserContains' = 'user__contains'; 'TrackingId2Contains' = 'trackingId2__contains'; 'PlatformIn' = 'platform__in'; 'AppVersionIn' = 'appVersion__in'; 'HealthStateIn' = 'healthState__in'; 'DeviceIdContains' = 'deviceId__contains' }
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

function Get-SentinelOneRangerTableView {
<#
    .SYNOPSIS
        Get Network Discovery Table

    .DESCRIPTION
        The Get-SentinelOneRangerTableView cmdlet invokes the GET method of the /web/api/v2.1/ranger/table-view endpoint (Get Network Discovery Table)

        Get the data for each row in the Network Discovery Device Inventory Table. Best practice: Set filters. Each row is a set of parameters that quickly fills the pagination limits.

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
        'osType', 'osName', 'id', 'deviceType', 'osVersion', 'managedState', 'manufacturer', 'firstSeen', 'lastSeen', 'subnetAddress', 'gatewayMacAddress', 'macAddress', 'localIp', 'externalIp', 'archived', 'networkName', 'deviceReview', 'domain', 'hasUserLabel'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        Single Account ID to filter by. Example: "225494730938493804".

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER OsType
        OS type

    .PARAMETER OsTypes
        Included OS types

    .PARAMETER Period
        Period. Example: "latest".

        Default value: latest

        Allowed values:
        'latest', 'last12h', 'last24h', 'last3d', 'last7d'

    .PARAMETER OsName
        Os name

    .PARAMETER OsVersion
        Os version

    .PARAMETER LocalIp
        Search using local IP

    .PARAMETER ExternalIp
        Search using external IP

    .PARAMETER NetworkName
        Search using network name

    .PARAMETER Ids
        List of device ids. Example: "225494730938493804,225494730938493915".

    .PARAMETER DeviceType
        Device type. Example: "Server/Workstation/...".

    .PARAMETER DeviceTypes
        Device types

    .PARAMETER MacAddress
        A mac address to search for

    .PARAMETER GatewayMacAddress
        A gateway mac address to search for

    .PARAMETER Domains
        Included network domains. Example: "mybusiness,workgroup".

    .PARAMETER SiteNames
        Included site names. Example: "Office,Test".

    .PARAMETER FirstSeenLt
        Devices first seen before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER FirstSeenLte
        Devices first seen before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER FirstSeenGt
        Devices first seen after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER FirstSeenGte
        Devices first seen after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER FirstSeenBetween
        Date range refor first seen(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER LastSeenLt
        Devices last seen before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastSeenLte
        Devices last seen before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastSeenGt
        Devices last seen after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastSeenGte
        Devices last seen after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastSeenBetween
        Date range for last seen(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER AgentIds
        List of agent ids. Example: "225494730938493804,225494730938493915".

    .PARAMETER ManagedState
        Is the device managed

    .PARAMETER ManagedStates
        Is the device managed

    .PARAMETER Manufacturer
        Manufacturer of the device or network interface

    .PARAMETER DiscoveryMethods
        Discovery methods

    .PARAMETER KnownFingerprintingData
        Known fingerprinting data. Example: "Manufacturer".

        Allowed values:
        'Manufacturer', 'Hostname', 'OS version', 'MAC Address'

    .PARAMETER Hostnames
        Hostnames

    .PARAMETER DeviceReviews
        The device review state

    .PARAMETER ExternalIpContains
        Free-text filter by visible IP (supports multiple values). Example: "192.168.0.1/24,10.1".

    .PARAMETER LocalIpContains
        Free-text filter by IP Address (supports multiple values). Example: "192.168.0.1/24,10.1".

    .PARAMETER SubnetAddressContains
        Free-text filter by Subnet Address (supports multiple values). Example: "192.168.0.1/24,10.1".

    .PARAMETER OsVersionContains
        Free-text filter by OS full name and version (supports multiple values). Example: "Service Pack 1".

    .PARAMETER ManufacturerContains
        Free-text filter by manufacturer (supports multiple values). Example: "Company".

    .PARAMETER MacAddressContains
        Free-text filter by mac address (supports multiple values). Example: "aa:ee:b1".

    .PARAMETER GatewayMacAddressContains
        Free-text filter by gateway mac address (supports multiple values). Example: "aa:ee:b1".

    .PARAMETER TcpPortsContains
        Free-text filter by tcp port (supports multiple values). Example: "80,24".

    .PARAMETER UdpPortsContains
        Free-text filter by udp port (supports multiple values). Example: "137,2002".

    .PARAMETER HostnamesContains
        Free-text filter by hostname (supports multiple values). Example: "s1_host,SomeHost".

    .PARAMETER NetworkNameContains
        Free-text filter by network name (supports multiple values). Example: "Office".

    .PARAMETER DeviceFunctionContains
        Free-text filter by device function (supports multiple values). Example: "security,mobile".

    .PARAMETER TagNameContains
        Free-text filter by tag name (supports multiple values). Example: "iot".

    .PARAMETER Query
        Query

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRangerTableView

        Returns the result of the /web/api/v2.1/ranger/table-view endpoint

    .EXAMPLE
        Get-SentinelOneRangerTableView -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/ranger/table-view endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneRangerTableView -AllResults

        Returns every item from the /web/api/v2.1/ranger/table-view endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/ranger/table-view
        Required permissions : Ranger.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerTableView.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RangerTableView')]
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
        [ValidateSet('osType', 'osName', 'id', 'deviceType', 'osVersion', 'managedState', 'manufacturer', 'firstSeen', 'lastSeen', 'subnetAddress', 'gatewayMacAddress', 'macAddress', 'localIp', 'externalIp', 'archived', 'networkName', 'deviceReview', 'domain', 'hasUserLabel')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$OsType,

        [Parameter(Mandatory = $false)]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('latest', 'last12h', 'last24h', 'last3d', 'last7d')]
        [string]$Period,

        [Parameter(Mandatory = $false)]
        [string]$OsName,

        [Parameter(Mandatory = $false)]
        [string]$OsVersion,

        [Parameter(Mandatory = $false)]
        [string]$LocalIp,

        [Parameter(Mandatory = $false)]
        [string]$ExternalIp,

        [Parameter(Mandatory = $false)]
        [string]$NetworkName,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string]$DeviceType,

        [Parameter(Mandatory = $false)]
        [string[]]$DeviceTypes,

        [Parameter(Mandatory = $false)]
        [string]$MacAddress,

        [Parameter(Mandatory = $false)]
        [string]$GatewayMacAddress,

        [Parameter(Mandatory = $false)]
        [string[]]$Domains,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteNames,

        [Parameter(Mandatory = $false)]
        [Alias('firstSeen__lt')]
        [string]$FirstSeenLt,

        [Parameter(Mandatory = $false)]
        [Alias('firstSeen__lte')]
        [string]$FirstSeenLte,

        [Parameter(Mandatory = $false)]
        [Alias('firstSeen__gt')]
        [string]$FirstSeenGt,

        [Parameter(Mandatory = $false)]
        [Alias('firstSeen__gte')]
        [string]$FirstSeenGte,

        [Parameter(Mandatory = $false)]
        [Alias('firstSeen__between')]
        [string]$FirstSeenBetween,

        [Parameter(Mandatory = $false)]
        [Alias('lastSeen__lt')]
        [string]$LastSeenLt,

        [Parameter(Mandatory = $false)]
        [Alias('lastSeen__lte')]
        [string]$LastSeenLte,

        [Parameter(Mandatory = $false)]
        [Alias('lastSeen__gt')]
        [string]$LastSeenGt,

        [Parameter(Mandatory = $false)]
        [Alias('lastSeen__gte')]
        [string]$LastSeenGte,

        [Parameter(Mandatory = $false)]
        [Alias('lastSeen__between')]
        [string]$LastSeenBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentIds,

        [Parameter(Mandatory = $false)]
        [string]$ManagedState,

        [Parameter(Mandatory = $false)]
        [string[]]$ManagedStates,

        [Parameter(Mandatory = $false)]
        [string]$Manufacturer,

        [Parameter(Mandatory = $false)]
        [string[]]$DiscoveryMethods,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Manufacturer', 'Hostname', 'OS version', 'MAC Address')]
        [string[]]$KnownFingerprintingData,

        [Parameter(Mandatory = $false)]
        [string[]]$Hostnames,

        [Parameter(Mandatory = $false)]
        [string[]]$DeviceReviews,

        [Parameter(Mandatory = $false)]
        [Alias('externalIp__contains')]
        [string[]]$ExternalIpContains,

        [Parameter(Mandatory = $false)]
        [Alias('localIp__contains')]
        [string[]]$LocalIpContains,

        [Parameter(Mandatory = $false)]
        [Alias('subnetAddress__contains')]
        [string[]]$SubnetAddressContains,

        [Parameter(Mandatory = $false)]
        [Alias('osVersion__contains')]
        [string[]]$OsVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('manufacturer__contains')]
        [string[]]$ManufacturerContains,

        [Parameter(Mandatory = $false)]
        [Alias('macAddress__contains')]
        [string[]]$MacAddressContains,

        [Parameter(Mandatory = $false)]
        [Alias('gatewayMacAddress__contains')]
        [string[]]$GatewayMacAddressContains,

        [Parameter(Mandatory = $false)]
        [Alias('tcpPorts__contains')]
        [int64[]]$TcpPortsContains,

        [Parameter(Mandatory = $false)]
        [Alias('udpPorts__contains')]
        [int64[]]$UdpPortsContains,

        [Parameter(Mandatory = $false)]
        [Alias('hostnames__contains')]
        [string[]]$HostnamesContains,

        [Parameter(Mandatory = $false)]
        [Alias('networkName__contains')]
        [string[]]$NetworkNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('deviceFunction__contains')]
        [string[]]$DeviceFunctionContains,

        [Parameter(Mandatory = $false)]
        [Alias('tagName__contains')]
        [string[]]$TagNameContains,

        [Parameter(Mandatory = $false)]
        [string]$Query,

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

        $ResourceUri = "/web/api/v2.1/ranger/table-view"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'FirstSeenLt' = 'firstSeen__lt'; 'FirstSeenLte' = 'firstSeen__lte'; 'FirstSeenGt' = 'firstSeen__gt'; 'FirstSeenGte' = 'firstSeen__gte'; 'FirstSeenBetween' = 'firstSeen__between'; 'LastSeenLt' = 'lastSeen__lt'; 'LastSeenLte' = 'lastSeen__lte'; 'LastSeenGt' = 'lastSeen__gt'; 'LastSeenGte' = 'lastSeen__gte'; 'LastSeenBetween' = 'lastSeen__between'; 'ExternalIpContains' = 'externalIp__contains'; 'LocalIpContains' = 'localIp__contains'; 'SubnetAddressContains' = 'subnetAddress__contains'; 'OsVersionContains' = 'osVersion__contains'; 'ManufacturerContains' = 'manufacturer__contains'; 'MacAddressContains' = 'macAddress__contains'; 'GatewayMacAddressContains' = 'gatewayMacAddress__contains'; 'TcpPortsContains' = 'tcpPorts__contains'; 'UdpPortsContains' = 'udpPorts__contains'; 'HostnamesContains' = 'hostnames__contains'; 'NetworkNameContains' = 'networkName__contains'; 'DeviceFunctionContains' = 'deviceFunction__contains'; 'TagNameContains' = 'tagName__contains' }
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

function Get-SentinelOneRangerGateways {
<#
    .SYNOPSIS
        Get Gateways

    .DESCRIPTION
        The Get-SentinelOneRangerGateways cmdlet invokes the GET method of the /web/api/v2.1/ranger/gateways endpoint (Get Gateways)

        Get the gateways in your deployment that match the filter from a Network Discovery scan.
        Network Discovery requires a Network Discovery license.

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
        'id', 'ip', 'macAddress', 'externalIp', 'allowScan', 'networkName', 'totalAgents', 'agentPercentage', 'createdAt', 'numberOfAgents', 'numberOfRangers', 'expiryDate', 'connectedRangers'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Query
        Free text query

    .PARAMETER Ip
        Search ip using a CIDR expression exact IP

    .PARAMETER MacAddress
        The gateway mac address

    .PARAMETER ExternalIp
        Search external ip using a CIDR expression or exact IP

    .PARAMETER AllowScan
        Do we allow scanning in this network

    .PARAMETER Ids
        List of gateway ids. Example: "225494730938493804,225494730938493915".

    .PARAMETER ScanOnlyLocalSubnets
        Allow remote tasks form this network

    .PARAMETER New
        True if this is network was first seen some days ago, 3 by default

    .PARAMETER Archived
        Archived network

    .PARAMETER NumberOfAgentsLt
        Agent count (less than)

    .PARAMETER NumberOfAgentsLte
        Agent count (less than or equal)

    .PARAMETER NumberOfAgentsGt
        Agent count (more than)

    .PARAMETER NumberOfAgentsGte
        Agent count (more than or equal)

    .PARAMETER NumberOfAgentsBetween
        The number of non decommissioned agents in this network. Example: "2-8".

    .PARAMETER NumberOfRangersLt
        Network Discovery count (less than)

    .PARAMETER NumberOfRangersLte
        Network Discovery count (less than or equal)

    .PARAMETER NumberOfRangersGt
        Network Discovery count (more than)

    .PARAMETER NumberOfRangersGte
        Network Discovery count (more than or equal)

    .PARAMETER NumberOfRangersBetween
        The number of non decommissioned agents in this network. Example: "2-8".

    .PARAMETER AgentPercentageLt
        Agent percentage (less than)

    .PARAMETER AgentPercentageLte
        Agent percentage (less than or equal)

    .PARAMETER AgentPercentageGt
        Agent percentage (more than)

    .PARAMETER AgentPercentageGte
        Agent percentage (more than or equal)

    .PARAMETER AgentPercentageBetween
        Percentage of agents of the account in this network calculated as numberOfAgents/totalAgents * 100. Example: "70-80".

    .PARAMETER TotalAgentsLt
        Total agents (less than)

    .PARAMETER TotalAgentsLte
        Total agents (less than or equal)

    .PARAMETER TotalAgentsGt
        Total agents (more than)

    .PARAMETER TotalAgentsGte
        Total agents (more than or equal)

    .PARAMETER TotalAgentsBetween
        The total of non decommissioned agents in the account. Example: "2-8".

    .PARAMETER ConnectedRangersLt
        Total agents (less than)

    .PARAMETER ConnectedRangersLte
        Total agents (less than or equal)

    .PARAMETER ConnectedRangersGt
        Total agents (more than)

    .PARAMETER ConnectedRangersGte
        Total agents (more than or equal)

    .PARAMETER ConnectedRangersBetween
        The total of non decommissioned agents in the account. Example: "2-8".

    .PARAMETER CreatedAtLt
        Gateway created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Gateway created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Gateway created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Gateway created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Date range for creation time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER UpdatedAtLt
        Gateway updated before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        Gateway updated before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGt
        Gateway updated after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        Gateway updated after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtBetween
        Date range for update time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER SmbScan
        SMB scan enabled

    .PARAMETER IcmpScan
        ICMP scan enabled

    .PARAMETER MdnsScan
        MDNS scan enabled

    .PARAMETER SnmpScan
        SNMP scan enabled

    .PARAMETER RdnsScan
        RDNS scan enabled

    .PARAMETER Manufacturer
        The gateway manufacturer obtained from the mac address

    .PARAMETER NetworkNameContains
        Free-text filter by network name (supports multiple values). Example: "Network1".

    .PARAMETER ExternalIpContains
        Free-text filter by visible IP (supports multiple values). Example: "192.168.0.1/24,10.1".

    .PARAMETER IpContains
        Free-text filter by IP Address (supports multiple values). Example: "192.168.0.1/24,10.1".

    .PARAMETER ManufacturerContains
        Free-text filter by manufacturer (supports multiple values). Example: "Company".

    .PARAMETER MacAddressContains
        Free-text filter by mac address (supports multiple values). Example: "aa:ee:b1".

    .PARAMETER TcpPortsContains
        Free-text filter by tcp port (supports multiple values). Example: "80,24".

    .PARAMETER UdpPortsContains
        Free-text filter by udp port (supports multiple values). Example: "137,2002".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRangerGateways

        Returns the result of the /web/api/v2.1/ranger/gateways endpoint

    .EXAMPLE
        Get-SentinelOneRangerGateways -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/ranger/gateways endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneRangerGateways -AllResults

        Returns every item from the /web/api/v2.1/ranger/gateways endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/ranger/gateways
        Required permissions : Ranger.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Gateways/Get-SentinelOneRangerGateways.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RangerGateways')]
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
        [ValidateSet('id', 'ip', 'macAddress', 'externalIp', 'allowScan', 'networkName', 'totalAgents', 'agentPercentage', 'createdAt', 'numberOfAgents', 'numberOfRangers', 'expiryDate', 'connectedRangers')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string]$Ip,

        [Parameter(Mandatory = $false)]
        [string]$MacAddress,

        [Parameter(Mandatory = $false)]
        [string]$ExternalIp,

        [Parameter(Mandatory = $false)]
        [string]$AllowScan,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [bool]$ScanOnlyLocalSubnets,

        [Parameter(Mandatory = $false)]
        [bool]$New,

        [Parameter(Mandatory = $false)]
        [bool]$Archived,

        [Parameter(Mandatory = $false)]
        [Alias('numberOfAgents__lt')]
        [int64]$NumberOfAgentsLt,

        [Parameter(Mandatory = $false)]
        [Alias('numberOfAgents__lte')]
        [int64]$NumberOfAgentsLte,

        [Parameter(Mandatory = $false)]
        [Alias('numberOfAgents__gt')]
        [int64]$NumberOfAgentsGt,

        [Parameter(Mandatory = $false)]
        [Alias('numberOfAgents__gte')]
        [int64]$NumberOfAgentsGte,

        [Parameter(Mandatory = $false)]
        [Alias('numberOfAgents__between')]
        [string]$NumberOfAgentsBetween,

        [Parameter(Mandatory = $false)]
        [Alias('numberOfRangers__lt')]
        [int64]$NumberOfRangersLt,

        [Parameter(Mandatory = $false)]
        [Alias('numberOfRangers__lte')]
        [int64]$NumberOfRangersLte,

        [Parameter(Mandatory = $false)]
        [Alias('numberOfRangers__gt')]
        [int64]$NumberOfRangersGt,

        [Parameter(Mandatory = $false)]
        [Alias('numberOfRangers__gte')]
        [int64]$NumberOfRangersGte,

        [Parameter(Mandatory = $false)]
        [Alias('numberOfRangers__between')]
        [string]$NumberOfRangersBetween,

        [Parameter(Mandatory = $false)]
        [Alias('agentPercentage__lt')]
        [double]$AgentPercentageLt,

        [Parameter(Mandatory = $false)]
        [Alias('agentPercentage__lte')]
        [double]$AgentPercentageLte,

        [Parameter(Mandatory = $false)]
        [Alias('agentPercentage__gt')]
        [double]$AgentPercentageGt,

        [Parameter(Mandatory = $false)]
        [Alias('agentPercentage__gte')]
        [double]$AgentPercentageGte,

        [Parameter(Mandatory = $false)]
        [Alias('agentPercentage__between')]
        [string]$AgentPercentageBetween,

        [Parameter(Mandatory = $false)]
        [Alias('totalAgents__lt')]
        [int64]$TotalAgentsLt,

        [Parameter(Mandatory = $false)]
        [Alias('totalAgents__lte')]
        [int64]$TotalAgentsLte,

        [Parameter(Mandatory = $false)]
        [Alias('totalAgents__gt')]
        [int64]$TotalAgentsGt,

        [Parameter(Mandatory = $false)]
        [Alias('totalAgents__gte')]
        [int64]$TotalAgentsGte,

        [Parameter(Mandatory = $false)]
        [Alias('totalAgents__between')]
        [string]$TotalAgentsBetween,

        [Parameter(Mandatory = $false)]
        [Alias('connectedRangers__lt')]
        [int64]$ConnectedRangersLt,

        [Parameter(Mandatory = $false)]
        [Alias('connectedRangers__lte')]
        [int64]$ConnectedRangersLte,

        [Parameter(Mandatory = $false)]
        [Alias('connectedRangers__gt')]
        [int64]$ConnectedRangersGt,

        [Parameter(Mandatory = $false)]
        [Alias('connectedRangers__gte')]
        [int64]$ConnectedRangersGte,

        [Parameter(Mandatory = $false)]
        [Alias('connectedRangers__between')]
        [string]$ConnectedRangersBetween,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lt')]
        [string]$UpdatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lte')]
        [string]$UpdatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gt')]
        [string]$UpdatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gte')]
        [string]$UpdatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__between')]
        [string]$UpdatedAtBetween,

        [Parameter(Mandatory = $false)]
        [bool]$SmbScan,

        [Parameter(Mandatory = $false)]
        [bool]$IcmpScan,

        [Parameter(Mandatory = $false)]
        [bool]$MdnsScan,

        [Parameter(Mandatory = $false)]
        [bool]$SnmpScan,

        [Parameter(Mandatory = $false)]
        [bool]$RdnsScan,

        [Parameter(Mandatory = $false)]
        [string]$Manufacturer,

        [Parameter(Mandatory = $false)]
        [Alias('networkName__contains')]
        [string[]]$NetworkNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('externalIp__contains')]
        [string[]]$ExternalIpContains,

        [Parameter(Mandatory = $false)]
        [Alias('ip__contains')]
        [string[]]$IpContains,

        [Parameter(Mandatory = $false)]
        [Alias('manufacturer__contains')]
        [string[]]$ManufacturerContains,

        [Parameter(Mandatory = $false)]
        [Alias('macAddress__contains')]
        [string[]]$MacAddressContains,

        [Parameter(Mandatory = $false)]
        [Alias('tcpPorts__contains')]
        [int64[]]$TcpPortsContains,

        [Parameter(Mandatory = $false)]
        [Alias('udpPorts__contains')]
        [int64[]]$UdpPortsContains,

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

        $ResourceUri = "/web/api/v2.1/ranger/gateways"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'NumberOfAgentsLt' = 'numberOfAgents__lt'; 'NumberOfAgentsLte' = 'numberOfAgents__lte'; 'NumberOfAgentsGt' = 'numberOfAgents__gt'; 'NumberOfAgentsGte' = 'numberOfAgents__gte'; 'NumberOfAgentsBetween' = 'numberOfAgents__between'; 'NumberOfRangersLt' = 'numberOfRangers__lt'; 'NumberOfRangersLte' = 'numberOfRangers__lte'; 'NumberOfRangersGt' = 'numberOfRangers__gt'; 'NumberOfRangersGte' = 'numberOfRangers__gte'; 'NumberOfRangersBetween' = 'numberOfRangers__between'; 'AgentPercentageLt' = 'agentPercentage__lt'; 'AgentPercentageLte' = 'agentPercentage__lte'; 'AgentPercentageGt' = 'agentPercentage__gt'; 'AgentPercentageGte' = 'agentPercentage__gte'; 'AgentPercentageBetween' = 'agentPercentage__between'; 'TotalAgentsLt' = 'totalAgents__lt'; 'TotalAgentsLte' = 'totalAgents__lte'; 'TotalAgentsGt' = 'totalAgents__gt'; 'TotalAgentsGte' = 'totalAgents__gte'; 'TotalAgentsBetween' = 'totalAgents__between'; 'ConnectedRangersLt' = 'connectedRangers__lt'; 'ConnectedRangersLte' = 'connectedRangers__lte'; 'ConnectedRangersGt' = 'connectedRangers__gt'; 'ConnectedRangersGte' = 'connectedRangers__gte'; 'ConnectedRangersBetween' = 'connectedRangers__between'; 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between'; 'UpdatedAtLt' = 'updatedAt__lt'; 'UpdatedAtLte' = 'updatedAt__lte'; 'UpdatedAtGt' = 'updatedAt__gt'; 'UpdatedAtGte' = 'updatedAt__gte'; 'UpdatedAtBetween' = 'updatedAt__between'; 'NetworkNameContains' = 'networkName__contains'; 'ExternalIpContains' = 'externalIp__contains'; 'IpContains' = 'ip__contains'; 'ManufacturerContains' = 'manufacturer__contains'; 'MacAddressContains' = 'macAddress__contains'; 'TcpPortsContains' = 'tcpPorts__contains'; 'UdpPortsContains' = 'udpPorts__contains' }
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

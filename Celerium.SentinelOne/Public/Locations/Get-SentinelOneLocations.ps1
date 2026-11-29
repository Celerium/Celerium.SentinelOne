function Get-SentinelOneLocations {
<#
    .SYNOPSIS
        Get Locations

    .DESCRIPTION
        The Get-SentinelOneLocations cmdlet invokes the GET method of the /web/api/v2.1/locations endpoint (Get Locations)

        Get the locations of Agents in a given scope that match the filter. Agent locations are based on endpoint network parameters (IP, DNS, NIC, Registry Key, or SentinelOne connection set for all true, at least one true, or none true and applied to a Site, Account, or Global). Agents detect their location settings and apply Firewall Control rules that have Location Aware parameters that match the Agent location. Agents can be in multiple locations at the same time. If an Agent that supports Locations does not detect that it is in a defined location, it uses the Firewall rules assigned to the Fallback location.
        Use this command with a filter for "hasFirewallRules" to find Locations that do not have matching Firewall Control rules. The response to this request includes the ID of the location, which you can use in other commands.
        Firewall Control and Location Awareness require Control SKU.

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
        'id', 'scope'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Ids
        Filter results by location IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER Scopes
        Filter results by scope. Example: "account".

        Allowed values:
        'account', 'site', 'global', 'group'

    .PARAMETER HasFirewallRules
        Filter by locations with/without firewall rules associated to them

    .PARAMETER NameContains
        Free-text filter by location name (supports multiple values). Example: "office".

    .PARAMETER DescriptionContains
        Free-text filter by description (supports multiple values). Example: "out of office".

    .PARAMETER CreatorContains
        Free-text filter by creator of the location (supports multiple values). Example: "max,mike".

    .PARAMETER ScopeNameContains
        Free-text filter by scope name (supports multiple values). Example: "my_group,my_site".

    .PARAMETER HostnameContains
        Free-text filter by hostname (supports multiple values). Example: "sentinelone.com,localhost".

    .PARAMETER IpAddressContains
        Free-text filter by IP address (supports multiple values). Example: "29.213.22.17".

    .PARAMETER RegistryKeyContains
        Free-text filter by registry key (supports multiple values). Example: "system\software,sentinel".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneLocations

        Returns the result of the /web/api/v2.1/locations endpoint

    .EXAMPLE
        Get-SentinelOneLocations -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/locations endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneLocations -AllResults

        Returns every item from the /web/api/v2.1/locations endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/locations
        Required permissions : Locations.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Locations/Get-SentinelOneLocations.html
#>

    [CmdletBinding()]
    [Alias('Get-S1Locations')]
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
        [ValidateSet('id', 'scope')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [ValidateSet('account', 'site', 'global', 'group')]
        [string[]]$Scopes,

        [Parameter(Mandatory = $false)]
        [bool]$HasFirewallRules,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [Alias('creator__contains')]
        [string[]]$CreatorContains,

        [Parameter(Mandatory = $false)]
        [Alias('scopeName__contains')]
        [string[]]$ScopeNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('hostname__contains')]
        [string[]]$HostnameContains,

        [Parameter(Mandatory = $false)]
        [Alias('ipAddress__contains')]
        [string[]]$IpAddressContains,

        [Parameter(Mandatory = $false)]
        [Alias('registryKey__contains')]
        [string[]]$RegistryKeyContains,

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

        $ResourceUri = "/web/api/v2.1/locations"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'NameContains' = 'name__contains'; 'DescriptionContains' = 'description__contains'; 'CreatorContains' = 'creator__contains'; 'ScopeNameContains' = 'scopeName__contains'; 'HostnameContains' = 'hostname__contains'; 'IpAddressContains' = 'ipAddress__contains'; 'RegistryKeyContains' = 'registryKey__contains' }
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

function Get-SentinelOneFirewallControlByFirewallRuleCategory {
<#
    .SYNOPSIS
        Get Firewall Rules

    .DESCRIPTION
        The Get-SentinelOneFirewallControlByFirewallRuleCategory cmdlet invokes the GET method of the /web/api/v2.1/firewall-control/{firewall_rule_category} endpoint (Get Firewall Rules)

        Get the Firewall Control rules for a scope specified by ID (run "accounts", "sites, "groups", or set "tenant" to "true") that match the filter.
        The response will be quite long because it includes all the rule properties, thus at least one of these filters is required: action, status, osType, name, or scope ID.

    .PARAMETER FirewallRuleCategory
        To affect Network Quarantine use network-quarantine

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
        'id', 'name', 'action', 'status', 'order'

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
        Free text search on name, tag, application, protocol

    .PARAMETER Scopes
        Return only firewall rules in this scope. Example: "account".

        Allowed values:
        'account', 'site', 'global', 'group'

    .PARAMETER Applications
        Return firewall rules with the filtered firewall class.

    .PARAMETER Name
        Return firewall rules with the filtered name.

    .PARAMETER Protocols
        Return firewall rules with the filtered protocols.

    .PARAMETER OsTypes
        Return firewall rules with the filtered os_type. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER Directions
        Return firewall rules with the filtered directions. Example: "any".

        Allowed values:
        'any', 'inbound', 'outbound'

    .PARAMETER Actions
        Return firewall rules with the filtered action. Example: "Allow".

        Allowed values:
        'Allow', 'Block'

    .PARAMETER Statuses
        Return firewall rules with the filtered status. Example: "Enabled".

        Allowed values:
        'Enabled', 'Disabled'

    .PARAMETER CreatedAtLt
        Return firewall rules created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Return firewall rules created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Return firewall rules created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Return firewall rules created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Return firewall rules created within this range (inclusive). Example: "1514978764288-1514978999999".

    .PARAMETER Ids
        List of ids to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER LocationIds
        Filter by associated locations. Example: "225494730938493804,225494730938493915".

    .PARAMETER TagIds
        Filter by associated tags. Example: "225494730938493804,225494730938493915".

    .PARAMETER NameContains
        Free-text filter by the Rule name (supports multiple values)

    .PARAMETER TagNameContains
        Free-text filter by the Tag name (supports multiple values)

    .PARAMETER ApplicationContains
        Free-text filter by application (supports multiple values)

    .PARAMETER ProtocolContains
        Free-text filter by protocol (supports multiple values)

    .PARAMETER ServiceContains
        Free-text filter by service (supports multiple values)

    .PARAMETER DisablePagination
        If true, all rules for requested scope will be returned

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneFirewallControlByFirewallRuleCategory -FirewallRuleCategory 'Example'

        Returns the result of the /web/api/v2.1/firewall-control/{firewall_rule_category} endpoint

    .EXAMPLE
        Get-SentinelOneFirewallControlByFirewallRuleCategory -FirewallRuleCategory 'Example' -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/firewall-control/{firewall_rule_category} endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneFirewallControlByFirewallRuleCategory -FirewallRuleCategory 'Example' -AllResults

        Returns every item from the /web/api/v2.1/firewall-control/{firewall_rule_category} endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/firewall-control/{firewall_rule_category}
        Required permissions : N/A
        Optional permissions : Firewall Control.view, Network Quarantine Control.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Get-SentinelOneFirewallControlByFirewallRuleCategory.html
#>

    [CmdletBinding()]
    [Alias('Get-S1FirewallControlByFirewallRuleCategory')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('firewall_rule_category')]
        [ValidateNotNullOrEmpty()]
        [string]$FirewallRuleCategory,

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
        [ValidateSet('id', 'name', 'action', 'status', 'order')]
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
        [ValidateSet('account', 'site', 'global', 'group')]
        [string[]]$Scopes,

        [Parameter(Mandatory = $false)]
        [string[]]$Applications,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string[]]$Protocols,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('any', 'inbound', 'outbound')]
        [string[]]$Directions,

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
        [string[]]$LocationIds,

        [Parameter(Mandatory = $false)]
        [string[]]$TagIds,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('tagName__contains')]
        [string[]]$TagNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('application__contains')]
        [string[]]$ApplicationContains,

        [Parameter(Mandatory = $false)]
        [Alias('protocol__contains')]
        [string[]]$ProtocolContains,

        [Parameter(Mandatory = $false)]
        [Alias('service__contains')]
        [string[]]$ServiceContains,

        [Parameter(Mandatory = $false)]
        [bool]$DisablePagination,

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

        $ResourceUri = "/web/api/v2.1/firewall-control/$([System.Uri]::EscapeDataString($FirewallRuleCategory))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'FirewallRuleCategory' -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between'; 'NameContains' = 'name__contains'; 'TagNameContains' = 'tagName__contains'; 'ApplicationContains' = 'application__contains'; 'ProtocolContains' = 'protocol__contains'; 'ServiceContains' = 'service__contains' }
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

function Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols {
<#
    .SYNOPSIS
        Get Protocols

    .DESCRIPTION
        The Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols cmdlet invokes the GET method of the /web/api/v2.1/firewall-control/{firewall_rule_category}/protocols endpoint (Get Protocols)

        Get a list of protocols that can be used in Firewall Control rules.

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
        'name'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER Query
        Full text search on protocols

    .PARAMETER DisablePagination
        If true, all rules for requested scope will be returned

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols -FirewallRuleCategory 'Example'

        Returns the result of the /web/api/v2.1/firewall-control/{firewall_rule_category}/protocols endpoint

    .EXAMPLE
        Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols -FirewallRuleCategory 'Example' -Limit 10

        Returns the result of the /web/api/v2.1/firewall-control/{firewall_rule_category}/protocols endpoint limited to the defined number of items

    .EXAMPLE
        Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols -FirewallRuleCategory 'Example' -AllResults

        Returns every item from the /web/api/v2.1/firewall-control/{firewall_rule_category}/protocols endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/firewall-control/{firewall_rule_category}/protocols
        Required permissions : N/A
        Optional permissions : Firewall Control.view, Network Quarantine Control.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols.html
#>

    [CmdletBinding()]
    [Alias('Get-S1FirewallControlByFirewallRuleCategoryProtocols')]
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
        [ValidateSet('name')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string]$Query,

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

        $ResourceUri = "/web/api/v2.1/firewall-control/$([System.Uri]::EscapeDataString($FirewallRuleCategory))/protocols"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'FirewallRuleCategory'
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

function Get-SentinelOneAccounts {
<#
    .SYNOPSIS
        Get Accounts / Get Account by ID

    .DESCRIPTION
        Parameter set [ List ] - The Get-SentinelOneAccounts cmdlet invokes the GET method of the /web/api/v2.1/accounts endpoint (Get Accounts)

        Get the Accounts, and their data, that match the filter. This command gives the Account IDs, which other commands require.
        Accounts are created by a Global User or by SentinelOne. Each Account contains Sites, which can inherit assets and settings. Each Account has one or more SKUs, that you assign to the Sites. To have both Core and Complete Sites in an Account, the Account must have both SKUs.

        Parameter set [ ById ] - The Get-SentinelOneAccounts cmdlet invokes the GET method of the /web/api/v2.1/accounts/{account_id} endpoint (Get Account by ID)

        Get Account data from a given Account ID. To get an Account ID, run "accounts".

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
        'id', 'name', 'totalLicenses', 'expiration', 'accountType', 'state', 'createdAt', 'updatedAt', 'activeLicenses', 'activeAgents', 'numberOfSites', 'usageType', 'billingMode'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER Ids
        A list of Account IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to search for. Example: "225494730938493804,225494730938493915".

    .PARAMETER Query
        Full text search for fields: name. (Note: on single-Account Consoles, the Account name will not be matched)

    .PARAMETER Name
        Name. Example: "My Account".

    .PARAMETER IsDefault
        Is default

    .PARAMETER AccountType
        Account type. Example: "Trial".

        Allowed values:
        'Trial', 'Paid'

    .PARAMETER Expiration
        Expiration. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER TotalLicenses
        Total licenses

    .PARAMETER ActiveLicenses
        Active licenses

    .PARAMETER Sku
        Sku. Example: "core".

    .PARAMETER Module
        Module. Example: "star,rso".

    .PARAMETER CreatedAt
        Timestamp of Account creation. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAt
        Timestamp of last update. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER State
        Account state. Example: "active".

        Allowed values:
        'active', 'expired', 'deleted'

    .PARAMETER States
        Filter by state, such as active or expired.

    .PARAMETER StatesNin
        List of states to not filter

    .PARAMETER Features
        Filter the list of Accounts for those that support this feature. Example: "firewall-control".

        Allowed values:
        'firewall-control', 'device-control', 'ioc'

    .PARAMETER UsageType
        Usage type. Example: "customer".

        Allowed values:
        'customer', 'mssp', 'ir'

    .PARAMETER BillingMode
        Billing mode. Example: "subscription".

        Allowed values:
        'subscription', 'consumption'

    .PARAMETER NameContains
        Free-text filter by account name (supports multiple values)

    .PARAMETER AccountId
        Account ID. You can get the ID from the Get accounts command. Example: "225494730938493804".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAccounts

        Returns the result of the /web/api/v2.1/accounts endpoint

    .EXAMPLE
        Get-SentinelOneAccounts -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/accounts endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneAccounts -AllResults

        Returns every item from the /web/api/v2.1/accounts endpoint by following the pagination cursor

    .EXAMPLE
        Get-SentinelOneAccounts -AccountId '1234567890'

        Returns the result of the /web/api/v2.1/accounts/{account_id} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/accounts
        Endpoint : GET /web/api/v2.1/accounts/{account_id}
        Required permissions : Accounts.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Accounts/Get-SentinelOneAccounts.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-S1Accounts', 'Get-SentinelOneAccountsById', 'Get-S1AccountsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('id', 'account_id')]
        [ValidateNotNullOrEmpty()]
        [string]$AccountId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Cursor,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('id', 'name', 'totalLicenses', 'expiration', 'accountType', 'state', 'createdAt', 'updatedAt', 'activeLicenses', 'activeAgents', 'numberOfSites', 'usageType', 'billingMode')]
        [string]$SortBy,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$Ids,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Query,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Name,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$IsDefault,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('Trial', 'Paid')]
        [string]$AccountType,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Expiration,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [int64]$TotalLicenses,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [int64]$ActiveLicenses,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Sku,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Module,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$CreatedAt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$UpdatedAt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('active', 'expired', 'deleted')]
        [string]$State,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$States,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$StatesNin,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('firewall-control', 'device-control', 'ioc')]
        [string[]]$Features,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('customer', 'mssp', 'ir')]
        [string]$UsageType,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('subscription', 'consumption')]
        [string]$BillingMode,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/web/api/v2.1/accounts/$([System.Uri]::EscapeDataString($AccountId))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'AccountId'
            }
            default {
                $ResourceUri = "/web/api/v2.1/accounts"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'NameContains' = 'name__contains' }
                if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }
            }
        }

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

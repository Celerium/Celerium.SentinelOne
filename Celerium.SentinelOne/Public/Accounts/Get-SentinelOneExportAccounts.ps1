function Get-SentinelOneExportAccounts {
<#
    .SYNOPSIS
        Export Accounts

    .DESCRIPTION
        The Get-SentinelOneExportAccounts cmdlet invokes the GET method of the /web/api/v2.1/export/accounts endpoint (Export Accounts)

        Export Accounts data to a CSV, for Accounts that match the filter.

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

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneExportAccounts

        Returns the result of the /web/api/v2.1/export/accounts endpoint

    .EXAMPLE
        Get-SentinelOneExportAccounts -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/export/accounts endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/export/accounts
        Required permissions : Accounts.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Accounts/Get-SentinelOneExportAccounts.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ExportAccounts')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [bool]$IsDefault,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Trial', 'Paid')]
        [string]$AccountType,

        [Parameter(Mandatory = $false)]
        [string]$Expiration,

        [Parameter(Mandatory = $false)]
        [int64]$TotalLicenses,

        [Parameter(Mandatory = $false)]
        [int64]$ActiveLicenses,

        [Parameter(Mandatory = $false)]
        [string]$Sku,

        [Parameter(Mandatory = $false)]
        [string]$Module,

        [Parameter(Mandatory = $false)]
        [string]$CreatedAt,

        [Parameter(Mandatory = $false)]
        [string]$UpdatedAt,

        [Parameter(Mandatory = $false)]
        [ValidateSet('active', 'expired', 'deleted')]
        [string]$State,

        [Parameter(Mandatory = $false)]
        [string[]]$States,

        [Parameter(Mandatory = $false)]
        [string[]]$StatesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('firewall-control', 'device-control', 'ioc')]
        [string[]]$Features,

        [Parameter(Mandatory = $false)]
        [ValidateSet('customer', 'mssp', 'ir')]
        [string]$UsageType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('subscription', 'consumption')]
        [string]$BillingMode,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/export/accounts"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'NameContains' = 'name__contains' }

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

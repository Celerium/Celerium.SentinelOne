function Get-SentinelOneSites {
<#
    .SYNOPSIS
        Get Sites / Get Site by ID

    .DESCRIPTION
        Parameter set [ List ] - The Get-SentinelOneSites cmdlet invokes the GET method of the /web/api/v2.1/sites endpoint (Get Sites)

        Get the Sites that match the filters.
        The response includes the IDs of Sites, which you can use in other commands.

        Parameter set [ ById ] - The Get-SentinelOneSites cmdlet invokes the GET method of the /web/api/v2.1/sites/{site_id} endpoint (Get Site by ID)

        Get the data of the Site of the ID. To get the ID, run "sites".
        The response shows the Site expiration date, SKU, licenses (total and active), token, Account name and ID, who and when it was created and changed, and its status.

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
        'id', 'name', 'totalLicenses', 'expiration', 'siteType', 'state', 'suite', 'createdAt', 'updatedAt', 'activeLicenses', 'accountName', 'sku', 'description', 'usageType'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Query
        Full text search for fields: name, account_name, description. (Note: on single-account consoles account name will not be matched)

    .PARAMETER Name
        Name. Example: "My Site".

    .PARAMETER IsDefault
        Is default

    .PARAMETER HealthStatus
        Health status

    .PARAMETER SiteType
        Site type. Example: "Trial".

        Allowed values:
        'Trial', 'Paid'

    .PARAMETER Expiration
        Expiration. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER TotalLicenses
        Total licenses

    .PARAMETER ActiveLicenses
        Active licenses

    .PARAMETER ExternalId
        Id in a CRM external system

    .PARAMETER Description
        The description for the Site

    .PARAMETER CreatedAt
        Timestamp of site creation. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAt
        Timestamp of last update. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER State
        Site state. Example: "active".

        Allowed values:
        'active', 'expired', 'deleted'

    .PARAMETER States
        List of states to filter

    .PARAMETER StatesNin
        List of states to not filter

    .PARAMETER Suite
        [DEPRECATED] Use sku instead. Example: "Core".

        Allowed values:
        'Core', 'Control', 'Complete'

    .PARAMETER Features
        If sent return only sites that support this features. Example: "firewall-control".

        Allowed values:
        'firewall-control', 'device-control', 'ioc'

    .PARAMETER Sku
        Sku. Example: "core".

    .PARAMETER Module
        Module. Example: "star,rso".

    .PARAMETER AccountId
        Account id. Example: "225494730938493804".

    .PARAMETER AdminOnly
        [DEPRECATED] Show sites the user has Admin privileges to

    .PARAMETER AvailableMoveSites
        Only return sites the user can move agents to

    .PARAMETER RegistrationToken
        Registration token. Example: "eyJ1cmwiOiAiaHR0cHM6Ly9jb25zb2xlLnNlbnRpbmVsb25lLm5ldCIsICJzaXRlX2tleSI6ICIwNzhkYjliMWUyOTA1Y2NhIn0=".

    .PARAMETER AccountNameContains
        Free-text filter by account name (supports multiple values)

    .PARAMETER NameContains
        Free-text filter by site name (supports multiple values)

    .PARAMETER DescriptionContains
        Free-text filter by site description (supports multiple values)

    .PARAMETER SiteId
        Site ID. Example: "225494730938493804".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSites

        Returns the result of the /web/api/v2.1/sites endpoint

    .EXAMPLE
        Get-SentinelOneSites -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/sites endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneSites -AllResults

        Returns every item from the /web/api/v2.1/sites endpoint by following the pagination cursor

    .EXAMPLE
        Get-SentinelOneSites -SiteId '1234567890'

        Returns the result of the /web/api/v2.1/sites/{site_id} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/sites
        Endpoint : GET /web/api/v2.1/sites/{site_id}
        Required permissions : Sites.view
        Optional permissions : Endpoints.moveToAnotherSite

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Sites/Get-SentinelOneSites.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-S1Sites', 'Get-SentinelOneSitesById', 'Get-S1SitesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('id', 'site_id')]
        [ValidateNotNullOrEmpty()]
        [string]$SiteId,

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
        [ValidateSet('id', 'name', 'totalLicenses', 'expiration', 'siteType', 'state', 'suite', 'createdAt', 'updatedAt', 'activeLicenses', 'accountName', 'sku', 'description', 'usageType')]
        [string]$SortBy,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Query,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Name,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$IsDefault,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$HealthStatus,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('Trial', 'Paid')]
        [string]$SiteType,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Expiration,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [int64]$TotalLicenses,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [int64]$ActiveLicenses,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$ExternalId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Description,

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
        [ValidateSet('Core', 'Control', 'Complete')]
        [string]$Suite,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('firewall-control', 'device-control', 'ioc')]
        [string[]]$Features,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Sku,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Module,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$AccountId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$AdminOnly,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$AvailableMoveSites,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$RegistrationToken,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('accountName__contains')]
        [string[]]$AccountNameContains,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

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
                $ResourceUri = "/web/api/v2.1/sites/$([System.Uri]::EscapeDataString($SiteId))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'SiteId'
            }
            default {
                $ResourceUri = "/web/api/v2.1/sites"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'AccountNameContains' = 'accountName__contains'; 'NameContains' = 'name__contains'; 'DescriptionContains' = 'description__contains' }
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

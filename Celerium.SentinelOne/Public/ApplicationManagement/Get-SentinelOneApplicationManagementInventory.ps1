function Get-SentinelOneApplicationManagementInventory {
<#
    .SYNOPSIS
        Get Application Inventory

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementInventory cmdlet invokes the GET method of the /web/api/v2.1/application-management/inventory endpoint (Get Application Inventory)

        Get application inventory data grouped by application name and vendor.

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        Single Account ID to filter by. Example: "225494730938493804".

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'applicationName', 'applicationVendor', 'applicationVersionsCount', 'endpointsCount'

    .PARAMETER EndpointUuidContains
        Free-text filter by endpoint uuid (supports multiple values)

    .PARAMETER OsVersions
        Included OS versions

    .PARAMETER Vendors
        Included vendors. Example: "Microsoft,Apple".

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER OsVersionContains
        Free-text filter by os version (supports multiple values). Example: "Windows 7 ServicePack1".

    .PARAMETER EndpointNameContains
        Free-text filter by endpoint name (supports multiple values). Example: "Office,Test".

    .PARAMETER NameContains
        Free-text filter by application name (supports multiple values). Example: "Office,Test".

    .PARAMETER VendorContains
        Free-text filter by vendor (supports multiple values). Example: "Microsoft,Apple".

    .PARAMETER OsArchitectures
        Included OS architectures

    .PARAMETER GroupIds
        Single Group ID to filter by. Example: "225494730938493804".

    .PARAMETER OsTypes
        Included OS types

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementInventory

        Returns the result of the /web/api/v2.1/application-management/inventory endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementInventory -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/application-management/inventory endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneApplicationManagementInventory -AllResults

        Returns every item from the /web/api/v2.1/application-management/inventory endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/inventory
        Required permissions : Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementInventory.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementInventory')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [ValidateSet('applicationName', 'applicationVendor', 'applicationVersionsCount', 'endpointsCount')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [Alias('endpointUuid__contains')]
        [string[]]$EndpointUuidContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OsVersions,

        [Parameter(Mandatory = $false)]
        [string[]]$Vendors,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [Alias('osVersion__contains')]
        [string[]]$OsVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('endpointName__contains')]
        [string[]]$EndpointNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('vendor__contains')]
        [string[]]$VendorContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OsArchitectures,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$OsTypes,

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

        $ResourceUri = "/web/api/v2.1/application-management/inventory"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'EndpointUuidContains' = 'endpointUuid__contains'; 'OsVersionContains' = 'osVersion__contains'; 'EndpointNameContains' = 'endpointName__contains'; 'NameContains' = 'name__contains'; 'VendorContains' = 'vendor__contains' }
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

function Get-SentinelOneApplicationManagementInventoryEndpoints {
<#
    .SYNOPSIS
        Get App Inventory Endpoints

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementInventoryEndpoints cmdlet invokes the GET method of the /web/api/v2.1/application-management/inventory/endpoints endpoint (Get App Inventory Endpoints)

        Get endpoint data for a specific application.

    .PARAMETER ApplicationName
        Name

    .PARAMETER ApplicationVendor
        Vendor

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER DetectionDateGte
        Application detection date after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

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
        'endpointName', 'endpointType', 'osType', 'osVersion', 'accountName', 'siteName', 'groupName', 'version', 'fileSize', 'detectionDate', 'applicationInstallationDate', 'cpuCount', 'coreCount', 'osArch', 'applicationInstallationPath'

    .PARAMETER EndpointUuidContains
        Free-text filter by endpoint uuid (supports multiple values)

    .PARAMETER OsVersions
        Included OS versions

    .PARAMETER DetectionDateLt
        Application detection date before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DetectionDateGt
        Application detection date after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER DetectionDateBetween
        Date range for application detection date(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER DetectionDateLte
        Application detection date before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER Versions
        Included application versions

    .PARAMETER EndpointNameContains
        Free-text filter by endpoint name (supports multiple values). Example: "Office,Test".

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
        Get-SentinelOneApplicationManagementInventoryEndpoints -ApplicationName 'Example' -ApplicationVendor 'Example'

        Returns the result of the /web/api/v2.1/application-management/inventory/endpoints endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementInventoryEndpoints -ApplicationName 'Example' -ApplicationVendor 'Example' -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/application-management/inventory/endpoints endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneApplicationManagementInventoryEndpoints -ApplicationName 'Example' -ApplicationVendor 'Example' -AllResults

        Returns every item from the /web/api/v2.1/application-management/inventory/endpoints endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/inventory/endpoints
        Required permissions : Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementInventoryEndpoints.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementInventoryEndpoints')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ApplicationName,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ApplicationVendor,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__gte')]
        [datetime]$DetectionDateGte,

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
        [ValidateSet('endpointName', 'endpointType', 'osType', 'osVersion', 'accountName', 'siteName', 'groupName', 'version', 'fileSize', 'detectionDate', 'applicationInstallationDate', 'cpuCount', 'coreCount', 'osArch', 'applicationInstallationPath')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [Alias('endpointUuid__contains')]
        [string[]]$EndpointUuidContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OsVersions,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__lt')]
        [datetime]$DetectionDateLt,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__gt')]
        [datetime]$DetectionDateGt,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__between')]
        [string]$DetectionDateBetween,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__lte')]
        [datetime]$DetectionDateLte,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [string[]]$Versions,

        [Parameter(Mandatory = $false)]
        [Alias('endpointName__contains')]
        [string[]]$EndpointNameContains,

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

        $ResourceUri = "/web/api/v2.1/application-management/inventory/endpoints"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'DetectionDateGte' = 'detectionDate__gte'; 'EndpointUuidContains' = 'endpointUuid__contains'; 'DetectionDateLt' = 'detectionDate__lt'; 'DetectionDateGt' = 'detectionDate__gt'; 'DetectionDateBetween' = 'detectionDate__between'; 'DetectionDateLte' = 'detectionDate__lte'; 'EndpointNameContains' = 'endpointName__contains' }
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

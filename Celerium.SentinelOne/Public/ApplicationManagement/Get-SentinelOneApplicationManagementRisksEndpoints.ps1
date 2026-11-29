function Get-SentinelOneApplicationManagementRisksEndpoints {
<#
    .SYNOPSIS
        Get Endpoints For Vulnerable App

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementRisksEndpoints cmdlet invokes the GET method of the /web/api/v2.1/application-management/risks/endpoints endpoint (Get Endpoints For Vulnerable App)

        Get a list of all endpoints installed with a specific application that contains vulnerabilities. Use applicationIds query parameter to include a single application id (required). For Ranger Insights license users, either use the applicationIds query parameter that can include multiple application IDs, or the applicationName and applicationVendors query parameters.

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER StatusMessageContains
        Free-text filter by status message (supports multiple values). Available with Ranger Insights. Example: "assigned to john,top priority".

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER ApplicationIds
        Included application versions by id. Example: "225494730938493804,225494730938493915".

    .PARAMETER DetectionDateGte
        Application detection date after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER AccountIds
        Single Account ID to filter by. Example: "225494730938493804".

    .PARAMETER ApplicationVendor
        Application vendor

    .PARAMETER DomainContains
        Free-text filter by domain (supports multiple values). Example: "mybusiness,workgroup".

    .PARAMETER DaysToMitigationBetween
        Date range for days left to mitigation. Available with Ranger Insights when using ticket integration. Example: "1-30".

    .PARAMETER Statuses
        Included statuses. Available with Ranger Insights.

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER ApplicationName
        Application name

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'name', 'osType', 'osVersion', 'endpointType', 'account', 'site', 'group', 'domain', 'detectionDate', 'daysDetected', 'applicationVersion', 'lastScanDate', 'lastScanResult', 'status', 'daysToMitigation'

    .PARAMETER EndpointUuidContains
        Free-text filter by endpoint uuid (supports multiple values)

    .PARAMETER LastScanDateLt
        Last scan date before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER OsVersions
        Included OS versions

    .PARAMETER Domains
        Included endpoint domains

    .PARAMETER LastScanDateGt
        Last scan date after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DetectionDateLt
        Application detection date before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER EndpointIdContains
        Free-text filter by endpoint id (supports multiple values)

    .PARAMETER DetectionDateGt
        Application detection date after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER DetectionDateLte
        Application detection date before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DetectionDateBetween
        Date range for application detection date(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER ApplicationVersions
        Included application versions

    .PARAMETER TicketIdContains
        Free-text filter by ticket id. Available with Ranger Insights when using ticket integration. Example: "ABC-123,ABCD-100".

    .PARAMETER EndpointNameContains
        Free-text filter by endpoint name (supports multiple values). Example: "Office,Test".

    .PARAMETER LastScanDateLte
        Last scan date before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastScanDateBetween
        Date range for last scan date(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER EndpointTypes
        Included endpoint types

    .PARAMETER GroupIds
        Single Group ID to filter by. Example: "225494730938493804".

    .PARAMETER OsTypes
        Included OS types

    .PARAMETER LastScanResults
        Included last scan results. Example: "Succeeded".

        Allowed values:
        'Succeeded', 'Failed'

    .PARAMETER DaysFromDetection
        Days from application detection, e.g. 12 days or more. Example: "12".

    .PARAMETER LastScanDateGte
        Last scan date after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksEndpoints

        Returns the result of the /web/api/v2.1/application-management/risks/endpoints endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksEndpoints -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/application-management/risks/endpoints endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksEndpoints -AllResults

        Returns every item from the /web/api/v2.1/application-management/risks/endpoints endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/risks/endpoints
        Required permissions : Applications Page.viewRisks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksEndpoints.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementRisksEndpoints')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [Alias('statusMessage__contains')]
        [string[]]$StatusMessageContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$ApplicationIds,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__gte')]
        [datetime]$DetectionDateGte,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$ApplicationVendor,

        [Parameter(Mandatory = $false)]
        [Alias('domain__contains')]
        [string[]]$DomainContains,

        [Parameter(Mandatory = $false)]
        [Alias('daysToMitigation__between')]
        [string]$DaysToMitigationBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$Statuses,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [string]$ApplicationName,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [ValidateSet('name', 'osType', 'osVersion', 'endpointType', 'account', 'site', 'group', 'domain', 'detectionDate', 'daysDetected', 'applicationVersion', 'lastScanDate', 'lastScanResult', 'status', 'daysToMitigation')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [Alias('endpointUuid__contains')]
        [string[]]$EndpointUuidContains,

        [Parameter(Mandatory = $false)]
        [Alias('lastScanDate__lt')]
        [datetime]$LastScanDateLt,

        [Parameter(Mandatory = $false)]
        [string[]]$OsVersions,

        [Parameter(Mandatory = $false)]
        [string[]]$Domains,

        [Parameter(Mandatory = $false)]
        [Alias('lastScanDate__gt')]
        [datetime]$LastScanDateGt,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__lt')]
        [datetime]$DetectionDateLt,

        [Parameter(Mandatory = $false)]
        [Alias('endpointId__contains')]
        [string[]]$EndpointIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__gt')]
        [datetime]$DetectionDateGt,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__lte')]
        [datetime]$DetectionDateLte,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__between')]
        [string]$DetectionDateBetween,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [string[]]$ApplicationVersions,

        [Parameter(Mandatory = $false)]
        [Alias('ticketId__contains')]
        [string[]]$TicketIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('endpointName__contains')]
        [string[]]$EndpointNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('lastScanDate__lte')]
        [datetime]$LastScanDateLte,

        [Parameter(Mandatory = $false)]
        [Alias('lastScanDate__between')]
        [string]$LastScanDateBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$EndpointTypes,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Succeeded', 'Failed')]
        [string[]]$LastScanResults,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 28)]
        [int64]$DaysFromDetection,

        [Parameter(Mandatory = $false)]
        [Alias('lastScanDate__gte')]
        [datetime]$LastScanDateGte,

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

        $ResourceUri = "/web/api/v2.1/application-management/risks/endpoints"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'StatusMessageContains' = 'statusMessage__contains'; 'DetectionDateGte' = 'detectionDate__gte'; 'DomainContains' = 'domain__contains'; 'DaysToMitigationBetween' = 'daysToMitigation__between'; 'EndpointUuidContains' = 'endpointUuid__contains'; 'LastScanDateLt' = 'lastScanDate__lt'; 'LastScanDateGt' = 'lastScanDate__gt'; 'DetectionDateLt' = 'detectionDate__lt'; 'EndpointIdContains' = 'endpointId__contains'; 'DetectionDateGt' = 'detectionDate__gt'; 'DetectionDateLte' = 'detectionDate__lte'; 'DetectionDateBetween' = 'detectionDate__between'; 'TicketIdContains' = 'ticketId__contains'; 'EndpointNameContains' = 'endpointName__contains'; 'LastScanDateLte' = 'lastScanDate__lte'; 'LastScanDateBetween' = 'lastScanDate__between'; 'LastScanDateGte' = 'lastScanDate__gte' }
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

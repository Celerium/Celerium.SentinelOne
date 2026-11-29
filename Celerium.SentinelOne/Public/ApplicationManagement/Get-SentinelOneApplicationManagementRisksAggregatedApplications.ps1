function Get-SentinelOneApplicationManagementRisksAggregatedApplications {
<#
    .SYNOPSIS
        Get Aggregated Applications With Risk

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementRisksAggregatedApplications cmdlet invokes the GET method of the /web/api/v2.1/application-management/risks/aggregated-applications endpoint (Get Aggregated Applications With Risk)

        Get data for all applications. Available with Ranger Insights license.

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER HighestSeverities
        Included highest severities. Example: "CRITICAL,HIGH".

    .PARAMETER DetectionDateGte
        Application detection date after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ApplicationTypes
        Application type. Available with Ranger Insights. Example: "A,p,p,l,i,c,a,t,i,o,n".

    .PARAMETER AccountIds
        Single Account ID to filter by. Example: "225494730938493804".

    .PARAMETER ExploitCodeMaturity
        Included exploit code maturity values. Available with Ranger Insights. Example: "Functional,High".

        Allowed values:
        'Unproven', 'High', 'Not Defined', 'Proof of Concept', 'Functional'

    .PARAMETER MostCommonStatuses
        Included most common status values. Available with Ranger Insights.

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER RemediationLevels
        Included remediation level values. Available with Ranger Insights. Example: "Official Fix,Temporary Fix".

        Allowed values:
        'Temporary Fix', 'Not Defined', 'Official Fix', 'Workaround', 'Unavailable'

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'name', 'vendor', 'highestRiskScore', 'highestNvdBaseScore', 'highestSeverity', 'exploitedInTheWild', 'exploitCodeMaturity', 'remediationLevel', 'detectionDate', 'daysDetected', 'versionCount', 'cveCount', 'endpointCount', 'applicationType', 'mostCommonStatus'

    .PARAMETER ExploitedInTheWild
        Included exploited in the wild values. Available with Ranger Insights. Example: "Unknown,Yes".

        Allowed values:
        'Not Defined', 'Unknown', 'Yes'

    .PARAMETER EndpointUuidContains
        Free-text filter by endpoint uuid (supports multiple values)

    .PARAMETER Domains
        Included domains.

    .PARAMETER DetectionDateLt
        Application detection date before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER Vendors
        Included vendors. Example: "Microsoft,Apple".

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

    .PARAMETER EndpointNameContains
        Free-text filter by endpoint name (supports multiple values). Example: "Office,Test".

    .PARAMETER CveIdContains
        Free-text filter by CVE id (supports multiple values). Example: "CVE-1234-5678".

    .PARAMETER EndpointTypes
        Included endpoint types. Example: "desktop,laptop".

    .PARAMETER VendorContains
        Free-text filter by vendor (supports multiple values). Example: "Microsoft,Apple".

    .PARAMETER NameContains
        Free-text filter by application name (supports multiple values). Example: "Office 1.1,Test".

    .PARAMETER GroupIds
        Single Group ID to filter by. Example: "225494730938493804".

    .PARAMETER OsTypes
        Included OS types. Example: "windows,linux".

    .PARAMETER DaysFromDetection
        Days from application detection, e.g. 12 days or more. Example: "12".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksAggregatedApplications

        Returns the result of the /web/api/v2.1/application-management/risks/aggregated-applications endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksAggregatedApplications -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/application-management/risks/aggregated-applications endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksAggregatedApplications -AllResults

        Returns every item from the /web/api/v2.1/application-management/risks/aggregated-applications endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/risks/aggregated-applications
        Required permissions : Applications Page.viewRisks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksAggregatedApplications.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementRisksAggregatedApplications')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$HighestSeverities,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__gte')]
        [datetime]$DetectionDateGte,

        [Parameter(Mandatory = $false)]
        [string[]]$ApplicationTypes,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Unproven', 'High', 'Not Defined', 'Proof of Concept', 'Functional')]
        [string[]]$ExploitCodeMaturity,

        [Parameter(Mandatory = $false)]
        [string[]]$MostCommonStatuses,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Temporary Fix', 'Not Defined', 'Official Fix', 'Workaround', 'Unavailable')]
        [string[]]$RemediationLevels,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [ValidateSet('name', 'vendor', 'highestRiskScore', 'highestNvdBaseScore', 'highestSeverity', 'exploitedInTheWild', 'exploitCodeMaturity', 'remediationLevel', 'detectionDate', 'daysDetected', 'versionCount', 'cveCount', 'endpointCount', 'applicationType', 'mostCommonStatus')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not Defined', 'Unknown', 'Yes')]
        [string[]]$ExploitedInTheWild,

        [Parameter(Mandatory = $false)]
        [Alias('endpointUuid__contains')]
        [string[]]$EndpointUuidContains,

        [Parameter(Mandatory = $false)]
        [string[]]$Domains,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__lt')]
        [datetime]$DetectionDateLt,

        [Parameter(Mandatory = $false)]
        [string[]]$Vendors,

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
        [Alias('endpointName__contains')]
        [string[]]$EndpointNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('cveId__contains')]
        [string[]]$CveIdContains,

        [Parameter(Mandatory = $false)]
        [string[]]$EndpointTypes,

        [Parameter(Mandatory = $false)]
        [Alias('vendor__contains')]
        [string[]]$VendorContains,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 28)]
        [int64]$DaysFromDetection,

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

        $ResourceUri = "/web/api/v2.1/application-management/risks/aggregated-applications"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'DetectionDateGte' = 'detectionDate__gte'; 'EndpointUuidContains' = 'endpointUuid__contains'; 'DetectionDateLt' = 'detectionDate__lt'; 'DetectionDateGt' = 'detectionDate__gt'; 'DetectionDateBetween' = 'detectionDate__between'; 'DetectionDateLte' = 'detectionDate__lte'; 'EndpointNameContains' = 'endpointName__contains'; 'CveIdContains' = 'cveId__contains'; 'VendorContains' = 'vendor__contains'; 'NameContains' = 'name__contains' }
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

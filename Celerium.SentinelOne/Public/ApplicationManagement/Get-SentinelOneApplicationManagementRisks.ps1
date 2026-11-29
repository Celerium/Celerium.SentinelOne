function Get-SentinelOneApplicationManagementRisks {
<#
    .SYNOPSIS
        Get CVE data

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementRisks cmdlet invokes the GET method of the /web/api/v2.1/application-management/risks endpoint (Get CVE data)

        Get the CVE vulnerability data for each CVE.

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER RiskUpdatedDateGt
        Significant CVE updates after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER DetectionDateGte
        CVE detection date after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER AccountIds
        Single Account ID to filter by. Example: "225494730938493804".

    .PARAMETER ApplicationNames
        Included application names. Example: "Office 1.1,Test".

    .PARAMETER DomainContains
        Free-text filter by domain (supports multiple values). Example: "mybusiness,workgroup".

    .PARAMETER ExploitCodeMaturity
        Included exploit code maturity values. Available for Singularity Vulnerability Management SKU. Example: "FUNCTIONAL,HIGH".

    .PARAMETER MitigationStatus
        Filters by the application's mitigation status values.Available for Singularity Vulnerability Management SKU. Example: "Not mitigated,To be patched,On hold".

        Allowed values:
        'NOT_MITIGATED', 'TO_BE_PATCHED', 'ON_HOLD'

    .PARAMETER PublishedDateBetween
        Date range for CVE publish date(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER RiskScoreBetween
        Risk score (inclusive). Available for Singularity Vulnerability Management SKU. Example: "5-8.9".

    .PARAMETER RemediationLevels
        Included remediation level values. Available for Singularity Vulnerability Management SKU. Example: "OFFICIAL_FIX,TEMPORARY_FIX".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER ApplicationVendorContains
        Free-text filter by vendor (supports multiple values). Example: "Microsoft,Apple".

    .PARAMETER PublishedDateGte
        CVE published date after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'accountId', 'siteId', 'cveId', 'endpointName', 'application', 'applicationVendor', 'baseScore', 'severity', 'daysDetected', 'detectionDate', 'publishedDate', 'lastScanDate', 'lastScanResult', 'nvdBaseScore', 'riskScore', 'exploitCodeMaturity', 'remediationLevel', 'reportConfidence', 'mitigationStatus'

    .PARAMETER ExploitedInTheWild
        Included exploited in the wild values. Available for Singularity Vulnerability Management SKU. Example: "EXPLOITED_UNKNOWN,YES".

    .PARAMETER RiskUpdatedDateLt
        Significant CVE updates before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER Severities
        Included severities. Example: "CRITICAL,HIGH".

    .PARAMETER IncludeRemovals
        Include also removed CVEs in the results

    .PARAMETER RiskUpdatedDateGte
        Significant CVE updates after or at this timestamp. Recommended for fetching delta-changes. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER OsVersions
        Included OS versions

    .PARAMETER AnalystVerdict
        Include Default(not edited)/ False Positives / Added CVEs for Vulnerabilities. Example: "Default,False Positive,Added CVE".

        Allowed values:
        'Default', 'False Positive', 'Added CVE'

    .PARAMETER Domains
        Included network domains. Example: "mybusiness,workgroup".

    .PARAMETER PublishedDateLt
        CVE published date before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER PublishedDateGt
        CVE published date after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DetectionDateLt
        CVE detection date before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DetectionDateGt
        CVE detection date after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER DetectionDateLte
        CVE detection date before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DetectionDateBetween
        Date range for CVE detection date(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER PublishedDateLte
        CVE published date before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ReportConfidence
        Included report confidence values. Available for Singularity Vulnerability Management SKU. Example: "REASONABLE,CONFIRMED".

    .PARAMETER RiskUpdatedDateBetween
        Significant CVE updates within this date range(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER EndpointNameContains
        Free-text filter by endpoint name (supports multiple values). Example: "Office,Test".

    .PARAMETER RiskUpdatedDateLte
        Significant CVE updates before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER Vendors
        Included vendors. Example: "Microsoft,Apple".

    .PARAMETER ApplicationContains
        Free-text filter by application name and version (supports multiple values). Example: "Office 1.1,Test".

    .PARAMETER CveIdContains
        Free-text filter by CVE id (supports multiple values). Example: "CVE-1234-5678".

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

    .PARAMETER DaysFromCveDetection
        Days from CVE detection, e.g. 12 days or more. Example: "12".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisks

        Returns the result of the /web/api/v2.1/application-management/risks endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisks -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/application-management/risks endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisks -AllResults

        Returns every item from the /web/api/v2.1/application-management/risks endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/risks
        Required permissions : Applications Page.viewRisks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisks.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementRisks')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [Alias('riskUpdatedDate__gt')]
        [datetime]$RiskUpdatedDateGt,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__gte')]
        [datetime]$DetectionDateGte,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$ApplicationNames,

        [Parameter(Mandatory = $false)]
        [Alias('domain__contains')]
        [string[]]$DomainContains,

        [Parameter(Mandatory = $false)]
        [string[]]$ExploitCodeMaturity,

        [Parameter(Mandatory = $false)]
        [ValidateSet('NOT_MITIGATED', 'TO_BE_PATCHED', 'ON_HOLD')]
        [string[]]$MitigationStatus,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__between')]
        [string]$PublishedDateBetween,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [Alias('riskScore__between')]
        [string]$RiskScoreBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$RemediationLevels,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [Alias('applicationVendor__contains')]
        [string[]]$ApplicationVendorContains,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__gte')]
        [datetime]$PublishedDateGte,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'accountId', 'siteId', 'cveId', 'endpointName', 'application', 'applicationVendor', 'baseScore', 'severity', 'daysDetected', 'detectionDate', 'publishedDate', 'lastScanDate', 'lastScanResult', 'nvdBaseScore', 'riskScore', 'exploitCodeMaturity', 'remediationLevel', 'reportConfidence', 'mitigationStatus')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [string[]]$ExploitedInTheWild,

        [Parameter(Mandatory = $false)]
        [Alias('riskUpdatedDate__lt')]
        [datetime]$RiskUpdatedDateLt,

        [Parameter(Mandatory = $false)]
        [string[]]$Severities,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeRemovals,

        [Parameter(Mandatory = $false)]
        [Alias('riskUpdatedDate__gte')]
        [datetime]$RiskUpdatedDateGte,

        [Parameter(Mandatory = $false)]
        [string[]]$OsVersions,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Default', 'False Positive', 'Added CVE')]
        [string[]]$AnalystVerdict,

        [Parameter(Mandatory = $false)]
        [string[]]$Domains,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__lt')]
        [datetime]$PublishedDateLt,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__gt')]
        [datetime]$PublishedDateGt,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__lt')]
        [datetime]$DetectionDateLt,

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
        [Alias('publishedDate__lte')]
        [datetime]$PublishedDateLte,

        [Parameter(Mandatory = $false)]
        [string[]]$ReportConfidence,

        [Parameter(Mandatory = $false)]
        [Alias('riskUpdatedDate__between')]
        [string]$RiskUpdatedDateBetween,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [Alias('endpointName__contains')]
        [string[]]$EndpointNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('riskUpdatedDate__lte')]
        [datetime]$RiskUpdatedDateLte,

        [Parameter(Mandatory = $false)]
        [string[]]$Vendors,

        [Parameter(Mandatory = $false)]
        [Alias('application__contains')]
        [string[]]$ApplicationContains,

        [Parameter(Mandatory = $false)]
        [Alias('cveId__contains')]
        [string[]]$CveIdContains,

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
        [int64]$DaysFromCveDetection,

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

        $ResourceUri = "/web/api/v2.1/application-management/risks"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'RiskUpdatedDateGt' = 'riskUpdatedDate__gt'; 'DetectionDateGte' = 'detectionDate__gte'; 'DomainContains' = 'domain__contains'; 'PublishedDateBetween' = 'publishedDate__between'; 'RiskScoreBetween' = 'riskScore__between'; 'ApplicationVendorContains' = 'applicationVendor__contains'; 'PublishedDateGte' = 'publishedDate__gte'; 'RiskUpdatedDateLt' = 'riskUpdatedDate__lt'; 'RiskUpdatedDateGte' = 'riskUpdatedDate__gte'; 'PublishedDateLt' = 'publishedDate__lt'; 'PublishedDateGt' = 'publishedDate__gt'; 'DetectionDateLt' = 'detectionDate__lt'; 'DetectionDateGt' = 'detectionDate__gt'; 'DetectionDateLte' = 'detectionDate__lte'; 'DetectionDateBetween' = 'detectionDate__between'; 'PublishedDateLte' = 'publishedDate__lte'; 'RiskUpdatedDateBetween' = 'riskUpdatedDate__between'; 'EndpointNameContains' = 'endpointName__contains'; 'RiskUpdatedDateLte' = 'riskUpdatedDate__lte'; 'ApplicationContains' = 'application__contains'; 'CveIdContains' = 'cveId__contains' }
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

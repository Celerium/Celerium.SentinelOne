function Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv {
<#
    .SYNOPSIS
        Aggregated Application Risk Data Export

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv cmdlet invokes the GET method of the /web/api/v2.1/application-management/risks/aggregated-applications/export/csv endpoint (Aggregated Application Risk Data Export)

        Export aggregated application data to CSV. Available with Ranger Insights license.

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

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

    .PARAMETER RemediationLevels
        Included remediation level values. Available with Ranger Insights. Example: "Official Fix,Temporary Fix".

        Allowed values:
        'Temporary Fix', 'Not Defined', 'Official Fix', 'Workaround', 'Unavailable'

    .PARAMETER CsvDelimiter
        "Optionally specify character to be used as CSV delimiter. Defaults to ",". Example: ",".

        Allowed values:
        ',', ';'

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

    .PARAMETER DetectionDateBetween
        Date range for application detection date(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER DetectionDateLte
        Application detection date before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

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

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv

        Returns the result of the /web/api/v2.1/application-management/risks/aggregated-applications/export/csv endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/application-management/risks/aggregated-applications/export/csv endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/risks/aggregated-applications/export/csv
        Required permissions : Applications Page.viewRisks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementRisksAggregatedApplicationsExportCsv')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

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
        [ValidateSet('Temporary Fix', 'Not Defined', 'Official Fix', 'Workaround', 'Unavailable')]
        [string[]]$RemediationLevels,

        [Parameter(Mandatory = $false)]
        [ValidateSet(',', ';')]
        [string]$CsvDelimiter,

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
        [Alias('detectionDate__between')]
        [string]$DetectionDateBetween,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__lte')]
        [datetime]$DetectionDateLte,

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
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/application-management/risks/aggregated-applications/export/csv"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'DetectionDateGte' = 'detectionDate__gte'; 'EndpointUuidContains' = 'endpointUuid__contains'; 'DetectionDateLt' = 'detectionDate__lt'; 'DetectionDateGt' = 'detectionDate__gt'; 'DetectionDateBetween' = 'detectionDate__between'; 'DetectionDateLte' = 'detectionDate__lte'; 'EndpointNameContains' = 'endpointName__contains'; 'CveIdContains' = 'cveId__contains'; 'VendorContains' = 'vendor__contains'; 'NameContains' = 'name__contains' }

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

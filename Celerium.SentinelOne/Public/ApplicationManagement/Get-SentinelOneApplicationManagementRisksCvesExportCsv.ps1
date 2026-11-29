function Get-SentinelOneApplicationManagementRisksCvesExportCsv {
<#
    .SYNOPSIS
        Application CVE Data Export

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementRisksCvesExportCsv cmdlet invokes the GET method of the /web/api/v2.1/application-management/risks/cves/export/csv endpoint (Application CVE Data Export)

        Export CVE data to CSV. Use applicationIds query parameter to include a single application id (required). For Ranger Insights license users, either use the applicationIds query parameter that can include multiple application IDs, or the applicationName and applicationVendors query parameters.

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER ApplicationIds
        Included application versions by id. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        Single Account ID to filter by. Example: "225494730938493804".

    .PARAMETER ApplicationVendor
        Application vendor

    .PARAMETER PublishedDateBetween
        Date range for CVE publish date(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER ApplicationName
        Application name

    .PARAMETER RemediationLevels
        Included remediation level values. Available with Ranger Insights. Example: "OFFICIAL_FIX,TEMPORARY_FIX".

        Allowed values:
        'Temporary Fix', 'Not Defined', 'Official Fix', 'Workaround', 'Unavailable'

    .PARAMETER CsvDelimiter
        "Optionally specify character to be used as CSV delimiter. Defaults to ",". Example: ",".

        Allowed values:
        ',', ';'

    .PARAMETER PublishedDateGte
        CVE published date after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ExploitedInTheWild
        Included exploited in the wild values. Available with Ranger Insights. Example: "EXPLOITED_UNKNOWN,YES".

        Allowed values:
        'Not Defined', 'Unknown', 'Yes'

    .PARAMETER Severities
        Included severities. Example: "CRITICAL,HIGH".

    .PARAMETER PublishedDateLt
        CVE published date before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER PublishedDateGt
        CVE published date after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER PublishedDateLte
        CVE published date before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ReportConfidence
        Included report confidence values. Available with Ranger Insights. Example: "REASONABLE,CONFIRMED".

        Allowed values:
        'Not Defined', 'Reasonable', 'Unknown', 'Confirmed'

    .PARAMETER ApplicationVersions
        Included application versions

    .PARAMETER CveIdContains
        Free-text filter by CVE id (supports multiple values). Example: "CVE-1234-5678".

    .PARAMETER GroupIds
        Single Group ID to filter by. Example: "225494730938493804".

    .PARAMETER AnalystVerdict
        Include Default(not edited)/ False Positives / Added CVEs for Vulnerabilities. Example: "Default,False Positive,Added CVE".

        Allowed values:
        'Added CVE', 'False Positive', 'Default'

    .PARAMETER ExploitCodeMaturity
        Included exploit code maturity values. Available with Ranger Insights. Example: "FUNCTIONAL,HIGH".

        Allowed values:
        'Unproven', 'High', 'Not Defined', 'Proof of Concept', 'Functional'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksCvesExportCsv

        Returns the result of the /web/api/v2.1/application-management/risks/cves/export/csv endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksCvesExportCsv -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/application-management/risks/cves/export/csv endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/risks/cves/export/csv
        Required permissions : Applications Page.viewRisks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksCvesExportCsv.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementRisksCvesExportCsv')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$ApplicationIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$ApplicationVendor,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__between')]
        [string]$PublishedDateBetween,

        [Parameter(Mandatory = $false)]
        [string]$ApplicationName,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Temporary Fix', 'Not Defined', 'Official Fix', 'Workaround', 'Unavailable')]
        [string[]]$RemediationLevels,

        [Parameter(Mandatory = $false)]
        [ValidateSet(',', ';')]
        [string]$CsvDelimiter,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__gte')]
        [datetime]$PublishedDateGte,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not Defined', 'Unknown', 'Yes')]
        [string[]]$ExploitedInTheWild,

        [Parameter(Mandatory = $false)]
        [string[]]$Severities,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__lt')]
        [datetime]$PublishedDateLt,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__gt')]
        [datetime]$PublishedDateGt,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__lte')]
        [datetime]$PublishedDateLte,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not Defined', 'Reasonable', 'Unknown', 'Confirmed')]
        [string[]]$ReportConfidence,

        [Parameter(Mandatory = $false)]
        [string[]]$ApplicationVersions,

        [Parameter(Mandatory = $false)]
        [Alias('cveId__contains')]
        [string[]]$CveIdContains,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Added CVE', 'False Positive', 'Default')]
        [string[]]$AnalystVerdict,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Unproven', 'High', 'Not Defined', 'Proof of Concept', 'Functional')]
        [string[]]$ExploitCodeMaturity,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/application-management/risks/cves/export/csv"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'PublishedDateBetween' = 'publishedDate__between'; 'PublishedDateGte' = 'publishedDate__gte'; 'PublishedDateLt' = 'publishedDate__lt'; 'PublishedDateGt' = 'publishedDate__gt'; 'PublishedDateLte' = 'publishedDate__lte'; 'CveIdContains' = 'cveId__contains' }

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

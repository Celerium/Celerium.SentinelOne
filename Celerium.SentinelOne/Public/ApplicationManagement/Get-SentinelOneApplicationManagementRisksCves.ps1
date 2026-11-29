function Get-SentinelOneApplicationManagementRisksCves {
<#
    .SYNOPSIS
        Get Application CVEs

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementRisksCves cmdlet invokes the GET method of the /web/api/v2.1/application-management/risks/cves endpoint (Get Application CVEs)

        Get CVE data for a specific application. Use applicationIds query parameter to include a single application id (required). For Ranger Insights license users, either use the applicationIds query parameter that can include multiple application IDs, or the applicationName and applicationVendors query parameters.

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER ApplicationIds
        Included application versions by id. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        Single Account ID to filter by. Example: "225494730938493804".

    .PARAMETER ApplicationVendor
        Application vendor

    .PARAMETER PublishedDateBetween
        Date range for CVE publish date(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER ApplicationName
        Application name

    .PARAMETER RemediationLevels
        Included remediation level values. Available with Ranger Insights. Example: "OFFICIAL_FIX,TEMPORARY_FIX".

        Allowed values:
        'Temporary Fix', 'Not Defined', 'Official Fix', 'Workaround', 'Unavailable'

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER PublishedDateGte
        CVE published date after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'cveId', 'severity', 'nvdBaseScore', 'publishedDate', 'riskScore', 'exploitedInTheWild', 'exploitCodeMaturity', 'remediationLevel', 'reportConfidence'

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

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER PublishedDateLte
        CVE published date before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ReportConfidence
        Included report confidence values. Available with Ranger Insights. Example: "REASONABLE,CONFIRMED".

        Allowed values:
        'Not Defined', 'Reasonable', 'Unknown', 'Confirmed'

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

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

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksCves

        Returns the result of the /web/api/v2.1/application-management/risks/cves endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksCves -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/application-management/risks/cves endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneApplicationManagementRisksCves -AllResults

        Returns every item from the /web/api/v2.1/application-management/risks/cves endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/risks/cves
        Required permissions : Applications Page.viewRisks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksCves.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementRisksCves')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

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
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [string]$ApplicationName,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Temporary Fix', 'Not Defined', 'Official Fix', 'Workaround', 'Unavailable')]
        [string[]]$RemediationLevels,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__gte')]
        [datetime]$PublishedDateGte,

        [Parameter(Mandatory = $false)]
        [ValidateSet('cveId', 'severity', 'nvdBaseScore', 'publishedDate', 'riskScore', 'exploitedInTheWild', 'exploitCodeMaturity', 'remediationLevel', 'reportConfidence')]
        [string]$SortBy,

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
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [Alias('publishedDate__lte')]
        [datetime]$PublishedDateLte,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not Defined', 'Reasonable', 'Unknown', 'Confirmed')]
        [string[]]$ReportConfidence,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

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

        $ResourceUri = "/web/api/v2.1/application-management/risks/cves"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'PublishedDateBetween' = 'publishedDate__between'; 'PublishedDateGte' = 'publishedDate__gte'; 'PublishedDateLt' = 'publishedDate__lt'; 'PublishedDateGt' = 'publishedDate__gt'; 'PublishedDateLte' = 'publishedDate__lte'; 'CveIdContains' = 'cveId__contains' }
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

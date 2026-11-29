function Get-SentinelOneThreatIntelligenceIocs {
<#
    .SYNOPSIS
        Get IOCs

    .DESCRIPTION
        The Get-SentinelOneThreatIntelligenceIocs cmdlet invokes the GET method of the /web/api/v2.1/threat-intelligence/iocs endpoint (Get IOCs)

        Get the IOCs of a specified Account that match the filter.
        Note: Using creationTime to sort results has been deprecated and should not be used. In the future, the ability to sort by creationTime will be removed. Please sort by uploadTime or updatedAt as an alternative.

    .PARAMETER CreatorContains
        Free-text filter by the user uploaded the Threat Intelligence indicator (supports multiple values). Example: "admin@sentinelone.com".

    .PARAMETER CreationTimeLt
        Creation Time as set by the user lesser than. Example: "2021-07-13T20:33:29.007906Z".

    .PARAMETER CreationTimeLte
        Creation Time as set by the user lesser or equal than. Example: "2021-07-11T20:33:29.007906Z".

    .PARAMETER Severity
        A list of severities to filter by (0-7)

    .PARAMETER UploadTimeLte
        The time at which the Threat Intelligence indicator was uploaded to SentinelOne DB lesser or equal than. Example: "2022-07-13T20:33:29.007906Z".

    .PARAMETER Uuids
        A list of unique Ids of the parent process of the indicator of compromise. Example: "2,c,f,f,a,e,8,7,1,1,9,7,f,2,0,d,8,6,4,f,e,8,3,6,3,e,e,e,6,6,5,1".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "4,2,6,4,1,8,0,3,0,2,1,2,0,7,3,7,6,2".

    .PARAMETER NameContains
        Free-text filter by the Indicator name (supports multiple values). Example: "foo.dll".

    .PARAMETER UpdatedAtGt
        The time at which the indicator was last updated in SentinelOne DB greater than. Example: "2021-07-13T20:33:29.007906Z".

    .PARAMETER MalwareNamesIn
        A list of malware names to filter by.

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'creationTime', 'uploadTime', 'updatedAt', 'source', 'type'

    .PARAMETER CreationTimeGt
        Creation Time as set by the user greater than. Example: "2021-07-12T20:33:29.007906Z".

    .PARAMETER ThreatActorTypesIn
        List of threat actor types associated with the indicator.

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER LabelsIn
        List of labels associated with the indicator.

    .PARAMETER Type
        The type of the Threat Intelligence indicator. Example: "IPv4".

        Allowed values:
        'DNS', 'IPV4', 'IPV6', 'MD5', 'SHA1', 'SHA256', 'URL'

    .PARAMETER ThreatActorsIn
        A list of threat actors to filter by

    .PARAMETER UpdatedAtLt
        The time at which the indicator was last updated in SentinelOne DB lesser than. Example: "2021-07-13T20:33:29.007906Z".

    .PARAMETER UploadTimeGte
        The time at which the Threat Intelligence indicator was uploaded to SentinelOne DB greater or equal than. Example: "2022-07-13T20:33:29.007906Z".

    .PARAMETER UpdatedAtGte
        The time at which the indicator was last updated in SentinelOne DB greater or equal than. Example: "2021-07-13T20:33:29.007906Z".

    .PARAMETER BatchId
        Unique ID of the uploaded indicators batch. Example: "atmtn000000028a881bcf939dc6d92ab55443".

    .PARAMETER CampaignNamesIn
        List of campaign names associated with the indicator.

    .PARAMETER UploadTimeLt
        The time at which the Threat Intelligence indicator was uploaded to SentinelOne DB lesser than. Example: "2021-07-13T20:33:29.007906Z".

    .PARAMETER CreationTimeGte
        Creation Time as set by the user greater or equal than. Example: "2021-07-13T20:33:29.007906Z".

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER UpdatedAtLte
        The time at which the indicator was last updated in SentinelOne DB lesser or equal than. Example: "2021-07-13T20:33:29.007906Z".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Source
        List of the sources of the identified Threat Intelligence indicator. Example: "AlienVault".

    .PARAMETER DescriptionContains
        Free-text filter by the description of the indicator (supports multiple values). Example: "Malicious-activity".

    .PARAMETER UploadTimeGt
        The time at which the Threat Intelligence indicator was uploaded to SentinelOne DB greater than. Example: "2022-07-13T20:33:29.007906Z".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "4,2,6,4,1,8,0,3,0,2,1,2,0,7,3,7,6,2".

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER CategoryIn
        The categories of the Threat Intelligence indicator, e.g. the malware type associated with the IOC

    .PARAMETER ExternalId
        The unique identifier of the indicator as provided by the Threat Intelligence source. Example: "e277603e-1060-5ad4-9937-c26c97f1ca68".

    .PARAMETER Value
        The value of the Threat Intelligence indicator. Example: "175.45.176.1".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneThreatIntelligenceIocs

        Returns the result of the /web/api/v2.1/threat-intelligence/iocs endpoint

    .EXAMPLE
        Get-SentinelOneThreatIntelligenceIocs -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/threat-intelligence/iocs endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneThreatIntelligenceIocs -AllResults

        Returns every item from the /web/api/v2.1/threat-intelligence/iocs endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/threat-intelligence/iocs
        Required permissions : Threat Intelligence.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Get-SentinelOneThreatIntelligenceIocs.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ThreatIntelligenceIocs')]
    param (
        [Parameter(Mandatory = $false)]
        [Alias('creator__contains')]
        [string[]]$CreatorContains,

        [Parameter(Mandatory = $false)]
        [Alias('creationTime__lt')]
        [datetime]$CreationTimeLt,

        [Parameter(Mandatory = $false)]
        [Alias('creationTime__lte')]
        [datetime]$CreationTimeLte,

        [Parameter(Mandatory = $false)]
        [int64[]]$Severity,

        [Parameter(Mandatory = $false)]
        [Alias('uploadTime__lte')]
        [datetime]$UploadTimeLte,

        [Parameter(Mandatory = $false)]
        [string[]]$Uuids,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gt')]
        [datetime]$UpdatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('malwareNames__in')]
        [string[]]$MalwareNamesIn,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'creationTime', 'uploadTime', 'updatedAt', 'source', 'type')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [Alias('creationTime__gt')]
        [datetime]$CreationTimeGt,

        [Parameter(Mandatory = $false)]
        [Alias('threatActorTypes__in')]
        [string[]]$ThreatActorTypesIn,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [Alias('labels__in')]
        [string[]]$LabelsIn,

        [Parameter(Mandatory = $false)]
        [ValidateSet('DNS', 'IPV4', 'IPV6', 'MD5', 'SHA1', 'SHA256', 'URL')]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [Alias('threatActors__in')]
        [string[]]$ThreatActorsIn,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lt')]
        [datetime]$UpdatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('uploadTime__gte')]
        [datetime]$UploadTimeGte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gte')]
        [datetime]$UpdatedAtGte,

        [Parameter(Mandatory = $false)]
        [string]$BatchId,

        [Parameter(Mandatory = $false)]
        [Alias('campaignNames__in')]
        [string[]]$CampaignNamesIn,

        [Parameter(Mandatory = $false)]
        [Alias('uploadTime__lt')]
        [datetime]$UploadTimeLt,

        [Parameter(Mandatory = $false)]
        [Alias('creationTime__gte')]
        [datetime]$CreationTimeGte,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lte')]
        [datetime]$UpdatedAtLte,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string[]]$Source,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [Alias('uploadTime__gt')]
        [datetime]$UploadTimeGt,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [Alias('category__in')]
        [string]$CategoryIn,

        [Parameter(Mandatory = $false)]
        [string]$ExternalId,

        [Parameter(Mandatory = $false)]
        [string]$Value,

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

        $ResourceUri = "/web/api/v2.1/threat-intelligence/iocs"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatorContains' = 'creator__contains'; 'CreationTimeLt' = 'creationTime__lt'; 'CreationTimeLte' = 'creationTime__lte'; 'UploadTimeLte' = 'uploadTime__lte'; 'NameContains' = 'name__contains'; 'UpdatedAtGt' = 'updatedAt__gt'; 'MalwareNamesIn' = 'malwareNames__in'; 'CreationTimeGt' = 'creationTime__gt'; 'ThreatActorTypesIn' = 'threatActorTypes__in'; 'LabelsIn' = 'labels__in'; 'ThreatActorsIn' = 'threatActors__in'; 'UpdatedAtLt' = 'updatedAt__lt'; 'UploadTimeGte' = 'uploadTime__gte'; 'UpdatedAtGte' = 'updatedAt__gte'; 'CampaignNamesIn' = 'campaignNames__in'; 'UploadTimeLt' = 'uploadTime__lt'; 'CreationTimeGte' = 'creationTime__gte'; 'UpdatedAtLte' = 'updatedAt__lte'; 'DescriptionContains' = 'description__contains'; 'UploadTimeGt' = 'uploadTime__gt'; 'CategoryIn' = 'category__in' }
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

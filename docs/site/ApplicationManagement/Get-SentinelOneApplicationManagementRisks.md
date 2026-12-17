---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ApplicationManagement
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisks.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneApplicationManagementRisks
---

# Get-SentinelOneApplicationManagementRisks

## SYNOPSIS

Get CVE data

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneApplicationManagementRisks [[-SiteIds] <string[]>] [[-RiskUpdatedDateGt] <datetime>]
 [[-SortOrder] <string>] [[-DetectionDateGte] <datetime>] [[-AccountIds] <string[]>]
 [[-ApplicationNames] <string[]>] [[-DomainContains] <string[]>] [[-ExploitCodeMaturity] <string[]>]
 [[-MitigationStatus] <string[]>] [[-PublishedDateBetween] <string>] [[-Cursor] <string>]
 [[-Skip] <long>] [[-RiskScoreBetween] <string>] [[-RemediationLevels] <string[]>] [[-Limit] <long>]
 [[-ApplicationVendorContains] <string[]>] [[-PublishedDateGte] <datetime>] [[-SortBy] <string>]
 [[-ExploitedInTheWild] <string[]>] [[-RiskUpdatedDateLt] <datetime>] [[-Severities] <string[]>]
 [[-IncludeRemovals] <bool>] [[-RiskUpdatedDateGte] <datetime>] [[-OsVersions] <string[]>]
 [[-AnalystVerdict] <string[]>] [[-Domains] <string[]>] [[-PublishedDateLt] <datetime>]
 [[-PublishedDateGt] <datetime>] [[-DetectionDateLt] <datetime>] [[-DetectionDateGt] <datetime>]
 [[-SkipCount] <bool>] [[-DetectionDateLte] <datetime>] [[-DetectionDateBetween] <string>]
 [[-PublishedDateLte] <datetime>] [[-ReportConfidence] <string[]>]
 [[-RiskUpdatedDateBetween] <string>] [[-CountOnly] <bool>] [[-EndpointNameContains] <string[]>]
 [[-RiskUpdatedDateLte] <datetime>] [[-Vendors] <string[]>] [[-ApplicationContains] <string[]>]
 [[-CveIdContains] <string[]>] [[-EndpointTypes] <string[]>] [[-GroupIds] <string[]>]
 [[-OsTypes] <string[]>] [[-LastScanResults] <string[]>] [[-DaysFromCveDetection] <long>]
 [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ApplicationManagementRisks

## DESCRIPTION

The Get-SentinelOneApplicationManagementRisks cmdlet invokes the GET method of the /web/api/v2.1/application-management/risks endpoint (Get CVE data)

Get the CVE vulnerability data for each CVE.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneApplicationManagementRisks
```

Returns the result of the /web/api/v2.1/application-management/risks endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneApplicationManagementRisks -SiteIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/application-management/risks endpoint limited to the defined SiteIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneApplicationManagementRisks -AllResults
```

Returns every item from the /web/api/v2.1/application-management/risks endpoint by following the pagination cursor

## PARAMETERS

### -AccountIds

Single Account ID to filter by.
Example: "225494730938493804".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AllResults

Returns all items from the endpoint by following the pagination cursor

When using this parameter there is no need to use the cursor parameter

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AnalystVerdict

Include Default(not edited)/ False Positives / Added CVEs for Vulnerabilities.
Example: "Default,False Positive,Added CVE".

Allowed values:
'Default', 'False Positive', 'Added CVE'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 24
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ApplicationContains

Free-text filter by application name and version (supports multiple values).
Example: "Office 1.1,Test".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- application__contains
ParameterSets:
- Name: (All)
  Position: 40
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ApplicationNames

Included application names.
Example: "Office 1.1,Test".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ApplicationVendorContains

Free-text filter by vendor (supports multiple values).
Example: "Microsoft,Apple".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- applicationVendor__contains
ParameterSets:
- Name: (All)
  Position: 15
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CountOnly

If true, only total number of items will be returned, without any of the actual objects.

Default value: False

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 36
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Cursor

Cursor position returned by the last request.
Use to iterate over more than 1000 items.
Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 10
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CveIdContains

Free-text filter by CVE id (supports multiple values).
Example: "CVE-1234-5678".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cveId__contains
ParameterSets:
- Name: (All)
  Position: 41
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DaysFromCveDetection

Days from CVE detection, e.g.
12 days or more.
Example: "12".

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 46
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DetectionDateBetween

Date range for CVE detection date(format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978890136-1514978650130".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionDate__between
ParameterSets:
- Name: (All)
  Position: 32
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DetectionDateGt

CVE detection date after this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionDate__gt
ParameterSets:
- Name: (All)
  Position: 29
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DetectionDateGte

CVE detection date after or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionDate__gte
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DetectionDateLt

CVE detection date before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionDate__lt
ParameterSets:
- Name: (All)
  Position: 28
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DetectionDateLte

CVE detection date before or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionDate__lte
ParameterSets:
- Name: (All)
  Position: 31
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DomainContains

Free-text filter by domain (supports multiple values).
Example: "mybusiness,workgroup".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- domain__contains
ParameterSets:
- Name: (All)
  Position: 6
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Domains

Included network domains.
Example: "mybusiness,workgroup".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 25
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EndpointNameContains

Free-text filter by endpoint name (supports multiple values).
Example: "Office,Test".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- endpointName__contains
ParameterSets:
- Name: (All)
  Position: 37
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EndpointTypes

Included endpoint types

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 42
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ExploitCodeMaturity

Included exploit code maturity values.
Available for Singularity Vulnerability Management SKU.
Example: "FUNCTIONAL,HIGH".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 7
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ExploitedInTheWild

Included exploited in the wild values.
Available for Singularity Vulnerability Management SKU.
Example: "EXPLOITED_UNKNOWN,YES".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 18
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GroupIds

Single Group ID to filter by.
Example: "225494730938493804".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 43
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IncludeRemovals

Include also removed CVEs in the results

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 21
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LastScanResults

Included last scan results.
Example: "Succeeded".

Allowed values:
'Succeeded', 'Failed'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 45
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Limit

Limit number of returned items (1-1000).
Example: "10".

Default value: 10

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 14
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -MitigationStatus

Filters by the application's mitigation status values.Available for Singularity Vulnerability Management SKU.
Example: "Not mitigated,To be patched,On hold".

Allowed values:
'NOT_MITIGATED', 'TO_BE_PATCHED', 'ON_HOLD'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 8
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsTypes

Included OS types

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 44
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsVersions

Included OS versions

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 23
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PublishedDateBetween

Date range for CVE publish date(format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978890136-1514978650130".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- publishedDate__between
ParameterSets:
- Name: (All)
  Position: 9
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PublishedDateGt

CVE published date after this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- publishedDate__gt
ParameterSets:
- Name: (All)
  Position: 27
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PublishedDateGte

CVE published date after or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- publishedDate__gte
ParameterSets:
- Name: (All)
  Position: 16
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PublishedDateLt

CVE published date before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- publishedDate__lt
ParameterSets:
- Name: (All)
  Position: 26
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PublishedDateLte

CVE published date before or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- publishedDate__lte
ParameterSets:
- Name: (All)
  Position: 33
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Raw

Returns the full API response (data, pagination, & errors) instead of only the data

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RemediationLevels

Included remediation level values.
Available for Singularity Vulnerability Management SKU.
Example: "OFFICIAL_FIX,TEMPORARY_FIX".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 13
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ReportConfidence

Included report confidence values.
Available for Singularity Vulnerability Management SKU.
Example: "REASONABLE,CONFIRMED".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 34
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RiskScoreBetween

Risk score (inclusive).
Available for Singularity Vulnerability Management SKU.
Example: "5-8.9".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- riskScore__between
ParameterSets:
- Name: (All)
  Position: 12
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RiskUpdatedDateBetween

Significant CVE updates within this date range(format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978890136-1514978650130".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- riskUpdatedDate__between
ParameterSets:
- Name: (All)
  Position: 35
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RiskUpdatedDateGt

Significant CVE updates after this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- riskUpdatedDate__gt
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RiskUpdatedDateGte

Significant CVE updates after or at this timestamp.
Recommended for fetching delta-changes.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- riskUpdatedDate__gte
ParameterSets:
- Name: (All)
  Position: 22
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RiskUpdatedDateLt

Significant CVE updates before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- riskUpdatedDate__lt
ParameterSets:
- Name: (All)
  Position: 19
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RiskUpdatedDateLte

Significant CVE updates before or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- riskUpdatedDate__lte
ParameterSets:
- Name: (All)
  Position: 38
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Severities

Included severities.
Example: "CRITICAL,HIGH".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 20
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SiteIds

Single Site ID to filter by.
Example: "225494730938493804".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Skip

Skip first number of items (0-1000).
To iterate over more than 1000 items, use "cursor".
Example: "150".

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 11
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SkipCount

If true, total number of items will not be calculated, which speeds up execution time.

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 30
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SortBy

The column to sort the results by.
Example: "id".

Allowed values:
'id', 'accountId', 'siteId', 'cveId', 'endpointName', 'application', 'applicationVendor', 'baseScore', 'severity', 'daysDetected', 'detectionDate', 'publishedDate', 'lastScanDate', 'lastScanResult', 'nvdBaseScore', 'riskScore', 'exploitCodeMaturity', 'remediationLevel', 'reportConfidence', 'mitigationStatus'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 17
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SortOrder

Sort direction.
Example: "asc".

Allowed values:
'asc', 'desc'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Vendors

Included vendors.
Example: "Microsoft,Apple".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 39
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/application-management/risks
Required permissions : Applications Page.viewRisks


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisks.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ApplicationManagement
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksCves.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneApplicationManagementRisksCves
---

# Get-SentinelOneApplicationManagementRisksCves

## SYNOPSIS

Get Application CVEs

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneApplicationManagementRisksCves [[-SiteIds] <string[]>] [[-SortOrder] <string>]
 [[-ApplicationIds] <string[]>] [[-AccountIds] <string[]>] [[-ApplicationVendor] <string>]
 [[-PublishedDateBetween] <string>] [[-Cursor] <string>] [[-Skip] <long>]
 [[-ApplicationName] <string>] [[-RemediationLevels] <string[]>] [[-Limit] <long>]
 [[-PublishedDateGte] <datetime>] [[-SortBy] <string>] [[-ExploitedInTheWild] <string[]>]
 [[-Severities] <string[]>] [[-PublishedDateLt] <datetime>] [[-PublishedDateGt] <datetime>]
 [[-SkipCount] <bool>] [[-PublishedDateLte] <datetime>] [[-ReportConfidence] <string[]>]
 [[-CountOnly] <bool>] [[-ApplicationVersions] <string[]>] [[-CveIdContains] <string[]>]
 [[-GroupIds] <string[]>] [[-AnalystVerdict] <string[]>] [[-ExploitCodeMaturity] <string[]>]
 [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ApplicationManagementRisksCves

## DESCRIPTION

The Get-SentinelOneApplicationManagementRisksCves cmdlet invokes the GET method of the /web/api/v2.1/application-management/risks/cves endpoint (Get Application CVEs)

Get CVE data for a specific application.
Use applicationIds query parameter to include a single application id (required).
For Ranger Insights license users, either use the applicationIds query parameter that can include multiple application IDs, or the applicationName and applicationVendors query parameters.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneApplicationManagementRisksCves
```

Returns the result of the /web/api/v2.1/application-management/risks/cves endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneApplicationManagementRisksCves -SiteIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/application-management/risks/cves endpoint limited to the defined SiteIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneApplicationManagementRisksCves -AllResults
```

Returns every item from the /web/api/v2.1/application-management/risks/cves endpoint by following the pagination cursor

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
  Position: 3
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
'Added CVE', 'False Positive', 'Default'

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

### -ApplicationIds

Included application versions by id.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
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

### -ApplicationName

Application name

```yaml
Type: System.String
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

### -ApplicationVendor

Application vendor

```yaml
Type: System.String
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

### -ApplicationVersions

Included application versions

```yaml
Type: System.String[]
DefaultValue: ''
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
  Position: 20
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
  Position: 6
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
  Position: 22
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
Available with Ranger Insights.
Example: "FUNCTIONAL,HIGH".

Allowed values:
'Unproven', 'High', 'Not Defined', 'Proof of Concept', 'Functional'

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

### -ExploitedInTheWild

Included exploited in the wild values.
Available with Ranger Insights.
Example: "EXPLOITED_UNKNOWN,YES".

Allowed values:
'Not Defined', 'Unknown', 'Yes'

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
  Position: 23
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
  Position: 10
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
  Position: 5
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
  Position: 16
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
  Position: 11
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
  Position: 15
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
  Position: 18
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
Available with Ranger Insights.
Example: "OFFICIAL_FIX,TEMPORARY_FIX".

Allowed values:
'Temporary Fix', 'Not Defined', 'Official Fix', 'Workaround', 'Unavailable'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -ReportConfidence

Included report confidence values.
Available with Ranger Insights.
Example: "REASONABLE,CONFIRMED".

Allowed values:
'Not Defined', 'Reasonable', 'Unknown', 'Confirmed'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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
  Position: 14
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
  Position: 7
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
  Position: 17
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
'cveId', 'severity', 'nvdBaseScore', 'publishedDate', 'riskScore', 'exploitedInTheWild', 'exploitCodeMaturity', 'remediationLevel', 'reportConfidence'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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
  Position: 1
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

Endpoint : GET /web/api/v2.1/application-management/risks/cves
Required permissions : Applications Page.viewRisks


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksCves.html)

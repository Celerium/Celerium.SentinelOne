---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ApplicationManagement
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksCvesExportCsv.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneApplicationManagementRisksCvesExportCsv
---

# Get-SentinelOneApplicationManagementRisksCvesExportCsv

## SYNOPSIS

Application CVE Data Export

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneApplicationManagementRisksCvesExportCsv [[-SiteIds] <string[]>]
 [[-ApplicationIds] <string[]>] [[-AccountIds] <string[]>] [[-ApplicationVendor] <string>]
 [[-PublishedDateBetween] <string>] [[-ApplicationName] <string>] [[-RemediationLevels] <string[]>]
 [[-CsvDelimiter] <string>] [[-PublishedDateGte] <datetime>] [[-ExploitedInTheWild] <string[]>]
 [[-Severities] <string[]>] [[-PublishedDateLt] <datetime>] [[-PublishedDateGt] <datetime>]
 [[-PublishedDateLte] <datetime>] [[-ReportConfidence] <string[]>]
 [[-ApplicationVersions] <string[]>] [[-CveIdContains] <string[]>] [[-GroupIds] <string[]>]
 [[-AnalystVerdict] <string[]>] [[-ExploitCodeMaturity] <string[]>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ApplicationManagementRisksCvesExportCsv

## DESCRIPTION

The Get-SentinelOneApplicationManagementRisksCvesExportCsv cmdlet invokes the GET method of the /web/api/v2.1/application-management/risks/cves/export/csv endpoint (Application CVE Data Export)

Export CVE data to CSV.
Use applicationIds query parameter to include a single application id (required).
For Ranger Insights license users, either use the applicationIds query parameter that can include multiple application IDs, or the applicationName and applicationVendors query parameters.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneApplicationManagementRisksCvesExportCsv
```

Returns the result of the /web/api/v2.1/application-management/risks/cves/export/csv endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneApplicationManagementRisksCvesExportCsv -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/application-management/risks/cves/export/csv endpoint limited to the defined SiteIds scope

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
  Position: 2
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
  Position: 18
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
  Position: 1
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
  Position: 5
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
  Position: 3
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
  Position: 15
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CsvDelimiter

"Optionally specify character to be used as CSV delimiter.
Defaults to ",".
Example: ",".

Allowed values:
',', ';'

```yaml
Type: System.String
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
  Position: 16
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
  Position: 19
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
  Position: 9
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
  Position: 17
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
  Position: 4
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
  Position: 12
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
  Position: 8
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
  Position: 11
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
  Position: 13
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
  Position: 6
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
  Position: 14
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
  Position: 10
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/application-management/risks/cves/export/csv
Required permissions : Applications Page.viewRisks


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksCvesExportCsv.html)

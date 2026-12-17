---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ApplicationManagement
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv
---

# Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv

## SYNOPSIS

Aggregated Application Risk Data Export

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv [[-SiteIds] <string[]>]
 [[-HighestSeverities] <string[]>] [[-DetectionDateGte] <datetime>] [[-ApplicationTypes] <string[]>]
 [[-AccountIds] <string[]>] [[-ExploitCodeMaturity] <string[]>] [[-MostCommonStatuses] <string[]>]
 [[-RemediationLevels] <string[]>] [[-CsvDelimiter] <string>] [[-ExploitedInTheWild] <string[]>]
 [[-EndpointUuidContains] <string[]>] [[-Domains] <string[]>] [[-DetectionDateLt] <datetime>]
 [[-Vendors] <string[]>] [[-DetectionDateGt] <datetime>] [[-DetectionDateBetween] <string>]
 [[-DetectionDateLte] <datetime>] [[-EndpointNameContains] <string[]>] [[-CveIdContains] <string[]>]
 [[-EndpointTypes] <string[]>] [[-VendorContains] <string[]>] [[-NameContains] <string[]>]
 [[-GroupIds] <string[]>] [[-OsTypes] <string[]>] [[-DaysFromDetection] <long>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ApplicationManagementRisksAggregatedApplicationsExportCsv

## DESCRIPTION

The Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv cmdlet invokes the GET method of the /web/api/v2.1/application-management/risks/aggregated-applications/export/csv endpoint (Aggregated Application Risk Data Export)

Export aggregated application data to CSV.
Available with Ranger Insights license.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv
```

Returns the result of the /web/api/v2.1/application-management/risks/aggregated-applications/export/csv endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/application-management/risks/aggregated-applications/export/csv endpoint limited to the defined SiteIds scope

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

### -ApplicationTypes

Application type.
Available with Ranger Insights.
Example: "A,p,p,l,i,c,a,t,i,o,n".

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
  Position: 8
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
  Position: 18
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DaysFromDetection

Days from application detection, e.g.
12 days or more.
Example: "12".

```yaml
Type: System.Int64
DefaultValue: 0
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

### -DetectionDateBetween

Date range for application detection date(format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978890136-1514978650130".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionDate__between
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

### -DetectionDateGt

Application detection date after this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionDate__gt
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

### -DetectionDateGte

Application detection date after or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionDate__gte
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

### -DetectionDateLt

Application detection date before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionDate__lt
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

### -DetectionDateLte

Application detection date before or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionDate__lte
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

### -Domains

Included domains.

```yaml
Type: System.String[]
DefaultValue: ''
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
  Position: 17
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EndpointTypes

Included endpoint types.
Example: "desktop,laptop".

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

### -EndpointUuidContains

Free-text filter by endpoint uuid (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- endpointUuid__contains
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

### -ExploitCodeMaturity

Included exploit code maturity values.
Available with Ranger Insights.
Example: "Functional,High".

Allowed values:
'Unproven', 'High', 'Not Defined', 'Proof of Concept', 'Functional'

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

### -ExploitedInTheWild

Included exploited in the wild values.
Available with Ranger Insights.
Example: "Unknown,Yes".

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
  Position: 22
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -HighestSeverities

Included highest severities.
Example: "CRITICAL,HIGH".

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

### -MostCommonStatuses

Included most common status values.
Available with Ranger Insights.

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

### -NameContains

Free-text filter by application name (supports multiple values).
Example: "Office 1.1,Test".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- name__contains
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

### -OsTypes

Included OS types.
Example: "windows,linux".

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
Example: "Official Fix,Temporary Fix".

Allowed values:
'Temporary Fix', 'Not Defined', 'Official Fix', 'Workaround', 'Unavailable'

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

### -VendorContains

Free-text filter by vendor (supports multiple values).
Example: "Microsoft,Apple".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- vendor__contains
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
  Position: 13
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

Endpoint : GET /web/api/v2.1/application-management/risks/aggregated-applications/export/csv
Required permissions : Applications Page.viewRisks


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementRisksAggregatedApplicationsExportCsv.html)

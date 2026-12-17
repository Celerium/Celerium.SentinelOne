---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: MobileIntegration
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Get-SentinelOneMobileIntegrationIncidents.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneMobileIntegrationIncidents
---

# Get-SentinelOneMobileIntegrationIncidents

## SYNOPSIS

Incidents - Get list of incidents

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneMobileIntegrationIncidents [[-SiteIds] <string[]>] [[-AccountIds] <string[]>]
 [[-CountOnly] <bool>] [[-GroupIds] <string[]>] [[-UserContains] <string>]
 [[-DeviceIdIn] <string[]>] [[-Cursor] <string>] [[-Tenant] <bool>] [[-SortOrder] <string>]
 [[-StatusActionIn] <string[]>] [[-IncidentStatusIn] <string[]>] [[-SeverityIn] <string[]>]
 [[-Skip] <long>] [[-AnalystVerdictIn] <string[]>] [[-SkipCount] <bool>] [[-Limit] <long>]
 [[-StatusIn] <string[]>] [[-KindIn] <string[]>] [[-SortBy] <string>] [[-DeviceIdContains] <string>]
 [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1MobileIntegrationIncidents

## DESCRIPTION

The Get-SentinelOneMobileIntegrationIncidents cmdlet invokes the GET method of the /web/api/v2.1/mobile-integration/incidents endpoint (Incidents - Get list of incidents)

Incidents - Get list of incidents

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneMobileIntegrationIncidents
```

Returns the result of the /web/api/v2.1/mobile-integration/incidents endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneMobileIntegrationIncidents -SiteIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/mobile-integration/incidents endpoint limited to the defined SiteIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneMobileIntegrationIncidents -AllResults
```

Returns every item from the /web/api/v2.1/mobile-integration/incidents endpoint by following the pagination cursor

## PARAMETERS

### -AccountIds

List of Account IDs to filter by.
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

### -AnalystVerdictIn

Include incident only of given analyst verdicts.
Example: "true_positive".

Allowed values:
'true_positive', 'false_positive', 'suspicious', 'undefined'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- analystVerdict__in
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
  Position: 2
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

### -DeviceIdContains

Include incidents by device IDs that contain text

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- deviceId__contains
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

### -DeviceIdIn

Include incidents only of given device ids.
Example: "a,b,c,-,1,2,3,-,4,5,6".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- deviceId__in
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

### -GroupIds

List of Group IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

### -IncidentStatusIn

Include incident only of given incident statuses.
Example: "unresolved".

Allowed values:
'unresolved', 'in_progress', 'resolved'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- incidentStatus__in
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

### -KindIn

Include incidents only of given kinds.
Example: "t,h,r,e,a,t".

Allowed values:
'threat', 'alert'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- kind__in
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
  Position: 15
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

### -SeverityIn

Include incident only of given severities.
Example: "low".

Allowed values:
'low', 'medium', 'high', 'critical'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- severity__in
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

### -SiteIds

List of Site IDs to filter by.
Example: "225494730938493804,225494730938493915".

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
  Position: 12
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
  Position: 14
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
'id', 'reportedTime', 'severity', 'status'

```yaml
Type: System.String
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
  Position: 8
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -StatusActionIn

Include incident only of given status actions.
Example: "conditional_access".

Allowed values:
'conditional_access', 'user_notified', 'not_mitigated', 'policy_block', 'no_action_taken'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- statusAction__in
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

### -StatusIn

Include incident only of given statuses.
Example: "not_mitigated".

Allowed values:
'not_mitigated', 'mitigated', 'admin_resolved', 'conditional_access'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- status__in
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

### -Tenant

Indicates a tenant scope request

```yaml
Type: System.Boolean
DefaultValue: False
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

### -UserContains

Include incidents by user email that contain text

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- user__contains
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/mobile-integration/incidents
Required permissions : Mobile Alerts.view, Mobile Threats.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Get-SentinelOneMobileIntegrationIncidents.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ThreatIntelligence
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Get-SentinelOneThreatIntelligenceIocs.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneThreatIntelligenceIocs
---

# Get-SentinelOneThreatIntelligenceIocs

## SYNOPSIS

Get IOCs

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneThreatIntelligenceIocs [[-CreatorContains] <string[]>] [[-CreationTimeLt] <datetime>]
 [[-CreationTimeLte] <datetime>] [[-Severity] <long[]>] [[-UploadTimeLte] <datetime>]
 [[-Uuids] <string[]>] [[-AccountIds] <string[]>] [[-NameContains] <string[]>]
 [[-UpdatedAtGt] <datetime>] [[-MalwareNamesIn] <string[]>] [[-SortBy] <string>]
 [[-CreationTimeGt] <datetime>] [[-ThreatActorTypesIn] <string[]>] [[-Cursor] <string>]
 [[-LabelsIn] <string[]>] [[-Type] <string>] [[-ThreatActorsIn] <string[]>]
 [[-UpdatedAtLt] <datetime>] [[-UploadTimeGte] <datetime>] [[-UpdatedAtGte] <datetime>]
 [[-BatchId] <string>] [[-CampaignNamesIn] <string[]>] [[-UploadTimeLt] <datetime>]
 [[-CreationTimeGte] <datetime>] [[-SkipCount] <bool>] [[-UpdatedAtLte] <datetime>]
 [[-Limit] <long>] [[-Source] <string[]>] [[-DescriptionContains] <string[]>]
 [[-UploadTimeGt] <datetime>] [[-CountOnly] <bool>] [[-Skip] <long>] [[-Tenant] <bool>]
 [[-SiteIds] <string[]>] [[-SortOrder] <string>] [[-CategoryIn] <string>] [[-ExternalId] <string>]
 [[-Value] <string>] [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ThreatIntelligenceIocs

## DESCRIPTION

The Get-SentinelOneThreatIntelligenceIocs cmdlet invokes the GET method of the /web/api/v2.1/threat-intelligence/iocs endpoint (Get IOCs)

Get the IOCs of a specified Account that match the filter.
Note: Using creationTime to sort results has been deprecated and should not be used.
In the future, the ability to sort by creationTime will be removed.
Please sort by uploadTime or updatedAt as an alternative.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneThreatIntelligenceIocs
```

Returns the result of the /web/api/v2.1/threat-intelligence/iocs endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneThreatIntelligenceIocs -AccountIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/threat-intelligence/iocs endpoint limited to the defined AccountIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneThreatIntelligenceIocs -AllResults
```

Returns every item from the /web/api/v2.1/threat-intelligence/iocs endpoint by following the pagination cursor

## PARAMETERS

### -AccountIds

List of Account IDs to filter by.
Example: "4,2,6,4,1,8,0,3,0,2,1,2,0,7,3,7,6,2".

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

### -BatchId

Unique ID of the uploaded indicators batch.
Example: "atmtn000000028a881bcf939dc6d92ab55443".

```yaml
Type: System.String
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

### -CampaignNamesIn

List of campaign names associated with the indicator.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- campaignNames__in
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

### -CategoryIn

The categories of the Threat Intelligence indicator, e.g.
the malware type associated with the IOC

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- category__in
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
  Position: 30
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CreationTimeGt

Creation Time as set by the user greater than.
Example: "2021-07-12T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- creationTime__gt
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

### -CreationTimeGte

Creation Time as set by the user greater or equal than.
Example: "2021-07-13T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- creationTime__gte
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

### -CreationTimeLt

Creation Time as set by the user lesser than.
Example: "2021-07-13T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- creationTime__lt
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

### -CreationTimeLte

Creation Time as set by the user lesser or equal than.
Example: "2021-07-11T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- creationTime__lte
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

### -CreatorContains

Free-text filter by the user uploaded the Threat Intelligence indicator (supports multiple values).
Example: "admin@sentinelone.com".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- creator__contains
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
  Position: 13
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DescriptionContains

Free-text filter by the description of the indicator (supports multiple values).
Example: "Malicious-activity".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- description__contains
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

### -ExternalId

The unique identifier of the indicator as provided by the Threat Intelligence source.
Example: "e277603e-1060-5ad4-9937-c26c97f1ca68".

```yaml
Type: System.String
DefaultValue: ''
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

### -LabelsIn

List of labels associated with the indicator.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- labels__in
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
  Position: 26
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -MalwareNamesIn

A list of malware names to filter by.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- malwareNames__in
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

### -NameContains

Free-text filter by the Indicator name (supports multiple values).
Example: "foo.dll".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- name__contains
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

### -Severity

A list of severities to filter by (0-7)

```yaml
Type: System.Int64[]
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

### -SiteIds

List of Site IDs to filter by.
Example: "4,2,6,4,1,8,0,3,0,2,1,2,0,7,3,7,6,2".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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
  Position: 31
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
  Position: 24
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
'id', 'creationTime', 'uploadTime', 'updatedAt', 'source', 'type'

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
  Position: 34
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Source

List of the sources of the identified Threat Intelligence indicator.
Example: "AlienVault".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -Tenant

Indicates a tenant scope request

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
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

### -ThreatActorsIn

A list of threat actors to filter by

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- threatActors__in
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

### -ThreatActorTypesIn

List of threat actor types associated with the indicator.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- threatActorTypes__in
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

### -Type

The type of the Threat Intelligence indicator.
Example: "IPv4".

Allowed values:
'DNS', 'IPV4', 'IPV6', 'MD5', 'SHA1', 'SHA256', 'URL'

```yaml
Type: System.String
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

### -UpdatedAtGt

The time at which the indicator was last updated in SentinelOne DB greater than.
Example: "2021-07-13T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__gt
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

### -UpdatedAtGte

The time at which the indicator was last updated in SentinelOne DB greater or equal than.
Example: "2021-07-13T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__gte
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

### -UpdatedAtLt

The time at which the indicator was last updated in SentinelOne DB lesser than.
Example: "2021-07-13T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__lt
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

### -UpdatedAtLte

The time at which the indicator was last updated in SentinelOne DB lesser or equal than.
Example: "2021-07-13T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__lte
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

### -UploadTimeGt

The time at which the Threat Intelligence indicator was uploaded to SentinelOne DB greater than.
Example: "2022-07-13T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- uploadTime__gt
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

### -UploadTimeGte

The time at which the Threat Intelligence indicator was uploaded to SentinelOne DB greater or equal than.
Example: "2022-07-13T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- uploadTime__gte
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

### -UploadTimeLt

The time at which the Threat Intelligence indicator was uploaded to SentinelOne DB lesser than.
Example: "2021-07-13T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- uploadTime__lt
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

### -UploadTimeLte

The time at which the Threat Intelligence indicator was uploaded to SentinelOne DB lesser or equal than.
Example: "2022-07-13T20:33:29.007906Z".

```yaml
Type: System.DateTime
DefaultValue: ''
SupportsWildcards: false
Aliases:
- uploadTime__lte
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

### -Uuids

A list of unique Ids of the parent process of the indicator of compromise.
Example: "2,c,f,f,a,e,8,7,1,1,9,7,f,2,0,d,8,6,4,f,e,8,3,6,3,e,e,e,6,6,5,1".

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

### -Value

The value of the Threat Intelligence indicator.
Example: "175.45.176.1".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/threat-intelligence/iocs
Required permissions : Threat Intelligence.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Get-SentinelOneThreatIntelligenceIocs.html)

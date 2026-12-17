---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Alerts
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Alerts/Get-SentinelOneCloudDetectionAlerts.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneCloudDetectionAlerts
---

# Get-SentinelOneCloudDetectionAlerts

## SYNOPSIS

Get alerts

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneCloudDetectionAlerts [[-Skip] <long>] [[-Limit] <long>] [[-Cursor] <string>]
 [[-CountOnly] <bool>] [[-SkipCount] <bool>] [[-SortBy] <string>] [[-SortOrder] <string>]
 [[-AccountIds] <string[]>] [[-SiteIds] <string[]>] [[-GroupIds] <string[]>] [[-Tenant] <bool>]
 [[-Ids] <string[]>] [[-Scopes] <string[]>] [[-CreatedAtLt] <string>] [[-CreatedAtGt] <string>]
 [[-CreatedAtLte] <string>] [[-CreatedAtGte] <string>] [[-ReportedAtLt] <string>]
 [[-ReportedAtGt] <string>] [[-ReportedAtLte] <string>] [[-ReportedAtGte] <string>]
 [[-IncidentStatus] <string[]>] [[-Severity] <string[]>] [[-OrigAgentOsRevisionContains] <string[]>]
 [[-OrigAgentVersionContains] <string[]>] [[-OrigAgentUuidContains] <string[]>]
 [[-OrigAgentNameContains] <string[]>] [[-SourceProcessNameContains] <string[]>]
 [[-RuleNameContains] <string[]>] [[-SourceProcessStorylineContains] <string[]>]
 [[-SourceProcessStorylineEquals] <string>] [[-SourceProcessCommandlineContains] <string[]>]
 [[-SourceProcessFileHashSha1Contains] <string[]>]
 [[-SourceProcessFileHashSha256Contains] <string[]>]
 [[-SourceProcessFileHashMd5Contains] <string[]>] [[-SourceProcessFilePathContains] <string[]>]
 [[-K8sClusterContains] <string[]>] [[-K8sNodeContains] <string[]>]
 [[-K8sNamespaceNameContains] <string[]>] [[-K8sNamespaceLabelsContains] <string[]>]
 [[-K8sControllerNameContains] <string[]>] [[-K8sControllerLabelsContains] <string[]>]
 [[-K8sPodContains] <string[]>] [[-K8sPodLabelsContains] <string[]>]
 [[-ContainerNameContains] <string[]>] [[-ContainerImageNameContains] <string[]>]
 [[-ContainerLabelsContains] <string[]>] [[-Query] <string>] [[-AnalystVerdict] <string[]>]
 [[-MachineType] <string[]>] [[-OsType] <string[]>] [[-DisablePagination] <bool>] [-AllResults]
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1CloudDetectionAlerts

## DESCRIPTION

The Get-SentinelOneCloudDetectionAlerts cmdlet invokes the GET method of the /web/api/v2.1/cloud-detection/alerts endpoint (Get alerts)

Get a list of alerts for a given scope

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneCloudDetectionAlerts
```

Returns the result of the /web/api/v2.1/cloud-detection/alerts endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneCloudDetectionAlerts -AccountIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/cloud-detection/alerts endpoint limited to the defined AccountIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneCloudDetectionAlerts -AllResults
```

Returns every item from the /web/api/v2.1/cloud-detection/alerts endpoint by following the pagination cursor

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
  Position: 7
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

Filter threats by a analyst verdict.
Example: "TRUE_POSITIVE".

Allowed values:
'UNDEFINED', 'TRUE_POSITIVE', 'FALSE_POSITIVE', 'SUSPICIOUS'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 48
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ContainerImageNameContains

Free-text filter by the endpoint container image name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- containerImageName__contains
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

### -ContainerLabelsContains

Free-text filter by the endpoint container labels (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- containerLabels__contains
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

### -ContainerNameContains

Free-text filter by the endpoint container name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- containerName__contains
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
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CreatedAtGt

Created at greater than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__gt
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

### -CreatedAtGte

Created at greater or equal than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__gte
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

### -CreatedAtLt

Created at lesser than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__lt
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

### -CreatedAtLte

Created at lesser or equal than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__lte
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
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DisablePagination

If true, all rules for requested scope will be returned

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 51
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
  Position: 9
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Ids

A list of Alert IDs.
Example: "225494730938493804,225494730938493915".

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

### -IncidentStatus

Filter threats by a incident status.
Example: "IN_PROGRESS".

Allowed values:
'UNRESOLVED', 'IN_PROGRESS', 'RESOLVED'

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

### -K8sClusterContains

Free-text filter by the endpoint Kubernetes cluster name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sCluster__contains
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

### -K8sControllerLabelsContains

Free-text filter by the endpoint Kubernetes controller labels (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sControllerLabels__contains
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

### -K8sControllerNameContains

Free-text filter by the endpoint Kubernetes controller name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sControllerName__contains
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

### -K8sNamespaceLabelsContains

Free-text filter by the endpoint Kubernetes namespace labels (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sNamespaceLabels__contains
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

### -K8sNamespaceNameContains

Free-text filter by the endpoint Kubernetes namespace name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sNamespaceName__contains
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

### -K8sNodeContains

Free-text filter by the endpoint Kubernetes node name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sNode__contains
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

### -K8sPodContains

Free-text filter by the endpoint Kubernetes pod name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sPod__contains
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

### -K8sPodLabelsContains

Free-text filter by the endpoint Kubernetes pod labels (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sPodLabels__contains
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
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -MachineType

agent machine type

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 49
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OrigAgentNameContains

Free-text filter by agent name.
Example: "ilia".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- origAgentName__contains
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

### -OrigAgentOsRevisionContains

Free-text filter by agent OS revision.
Example: "win7".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- origAgentOsRevision__contains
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

### -OrigAgentUuidContains

Free-text filter by agent UUID.
Example: "win7".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- origAgentUuid__contains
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

### -OrigAgentVersionContains

Free-text filter by agent OS version.
Example: "7.11".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- origAgentVersion__contains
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

### -OsType

Included OS types

Allowed values:
'linux', 'windows', 'macos', 'windows_legacy'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 50
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Query

Full text search for all fields

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 47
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

### -ReportedAtGt

Reported at greater than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- reportedAt__gt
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

### -ReportedAtGte

Reported at greater or equal than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- reportedAt__gte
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

### -ReportedAtLt

Reported at lesser than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- reportedAt__lt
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

### -ReportedAtLte

Reported at lesser or equal than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- reportedAt__lte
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

### -RuleNameContains

Free-text filter by rule name.
Example: "rule1".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ruleName__contains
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

### -Scopes

Filter results by scope.
Example: "site".

Allowed values:
'site', 'account', 'group', 'global'

```yaml
Type: System.String[]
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

### -Severity

Severity.
Example: "Low".

Allowed values:
'Info', 'Low', 'Medium', 'High', 'Critical'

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
  Position: 8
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
  Position: 0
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
  Position: 4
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

Allowed values: 68 values are accepted, use tab completion to view them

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
  Position: 6
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SourceProcessCommandlineContains

Free-text filter by source commandline.
Example: "rule1".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- sourceProcessCommandline__contains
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

### -SourceProcessFileHashMd5Contains

Free-text filter by source md5.
Example: "rule1".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- sourceProcessFileHashMd5__contains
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

### -SourceProcessFileHashSha1Contains

Free-text filter by source sha1.
Example: "rule1".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- sourceProcessFileHashSha1__contains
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

### -SourceProcessFileHashSha256Contains

Free-text filter by source sha255.
Example: "rule1".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- sourceProcessFileHashSha256__contains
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

### -SourceProcessFilePathContains

Free-text filter by source file path.
Example: "rule1".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- sourceProcessFilePath__contains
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

### -SourceProcessNameContains

Free-text filter by source process name.
Example: "proc1.exe".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- sourceProcessName__contains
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

### -SourceProcessStorylineContains

Free-text filter by source storyline.
Example: "rule1".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- sourceProcessStoryline__contains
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

### -SourceProcessStorylineEquals

Filter by exact source storyline.
Example: "3F2504E0-4F89-41D3-9A0C-0305E82C3301".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- sourceProcessStoryline__equals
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

### -Tenant

Indicates a tenant scope request

```yaml
Type: System.Boolean
DefaultValue: False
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/cloud-detection/alerts
Required permissions : Custom Alerts.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Alerts/Get-SentinelOneCloudDetectionAlerts.html)

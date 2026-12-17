---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Threats
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreats.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneThreats
---

# Get-SentinelOneThreats

## SYNOPSIS

Get Threats

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneThreats [[-Skip] <long>] [[-Limit] <long>] [[-Cursor] <string>] [[-CountOnly] <bool>]
 [[-SkipCount] <bool>] [[-SortBy] <string>] [[-SortOrder] <string>] [[-AccountIds] <string[]>]
 [[-SiteIds] <string[]>] [[-GroupIds] <string[]>] [[-Tenant] <bool>] [[-CreatedAtLt] <string>]
 [[-CreatedAtGt] <string>] [[-CreatedAtLte] <string>] [[-CreatedAtGte] <string>]
 [[-UpdatedAtLt] <string>] [[-UpdatedAtGt] <string>] [[-UpdatedAtLte] <string>]
 [[-UpdatedAtGte] <string>] [[-ContentHashes] <string[]>] [[-DisplayName] <string>]
 [[-MitigationStatuses] <string[]>] [[-MitigationStatusesNin] <string[]>] [[-AgentIds] <string[]>]
 [[-Storylines] <string[]>] [[-Ids] <string[]>] [[-CollectionIds] <string[]>]
 [[-Engines] <string[]>] [[-EnginesNin] <string[]>] [[-DetectionEngines] <string[]>]
 [[-DetectionEnginesNin] <string[]>] [[-Classifications] <string[]>]
 [[-ClassificationsNin] <string[]>] [[-ClassificationSources] <string[]>]
 [[-ClassificationSourcesNin] <string[]>] [[-AgentVersions] <string[]>]
 [[-AgentVersionsNin] <string[]>] [[-AgentMachineTypes] <string[]>]
 [[-AgentMachineTypesNin] <string[]>] [[-OsTypes] <string[]>] [[-OsTypesNin] <string[]>]
 [[-OsArchs] <string[]>] [[-OsNames] <string[]>] [[-OsNamesNin] <string[]>]
 [[-AgentIsActive] <bool>] [[-InitiatedBy] <string[]>] [[-InitiatedByNin] <string[]>]
 [[-ConfidenceLevels] <string[]>] [[-ConfidenceLevelsNin] <string[]>]
 [[-AnalystVerdicts] <string[]>] [[-AnalystVerdictsNin] <string[]>] [[-IncidentStatuses] <string[]>]
 [[-IncidentStatusesNin] <string[]>] [[-NoteExists] <bool>] [[-FailedActions] <bool>]
 [[-RebootRequired] <bool>] [[-PendingActions] <bool>] [[-ExternalTicketExists] <bool>]
 [[-ExternalTicketIds] <string[]>] [[-MitigatedPreemptively] <bool>] [[-AgentTagsData] <string>]
 [[-HasAgentTags] <bool>] [[-Query] <string>] [[-ContentHashContains] <string[]>]
 [[-ThreatDetailsContains] <string[]>] [[-FilePathContains] <string[]>]
 [[-ComputerNameContains] <string[]>] [[-UuidContains] <string[]>]
 [[-DetectionAgentVersionContains] <string[]>] [[-RealtimeAgentVersionContains] <string[]>]
 [[-DetectionAgentDomainContains] <string[]>] [[-CommandLineArgumentsContains] <string[]>]
 [[-InitiatedByUsernameContains] <string[]>] [[-StorylineContains] <string[]>]
 [[-OriginatedProcessContains] <string[]>] [[-PublisherNameContains] <string[]>]
 [[-SignerIdentityContains] <string[]>] [[-K8sClusterNameContains] <string[]>]
 [[-K8sNodeNameContains] <string[]>] [[-K8sNodeLabelsContains] <string[]>]
 [[-K8sNamespaceNameContains] <string[]>] [[-K8sNamespaceLabelsContains] <string[]>]
 [[-K8sControllerNameContains] <string[]>] [[-K8sControllerLabelsContains] <string[]>]
 [[-K8sPodNameContains] <string[]>] [[-K8sPodLabelsContains] <string[]>]
 [[-ContainerNameContains] <string[]>] [[-ContainerImageNameContains] <string[]>]
 [[-ContainerLabelsContains] <string[]>] [[-ExternalTicketIdContains] <string[]>]
 [[-CountsFor] <string>] [[-Resolved] <bool>] [[-CloudProvider] <string[]>]
 [[-CloudProviderNin] <string[]>] [[-AwsSecurityGroupsContains] <string[]>]
 [[-CloudAccountContains] <string[]>] [[-CloudImageContains] <string[]>]
 [[-CloudInstanceIdContains] <string[]>] [[-CloudInstanceSizeContains] <string[]>]
 [[-CloudLocationContains] <string[]>] [[-CloudNetworkContains] <string[]>]
 [[-AwsRoleContains] <string[]>] [[-AwsSubnetIdsContains] <string[]>]
 [[-AzureResourceGroupContains] <string[]>] [[-GcpServiceAccountContains] <string[]>] [-AllResults]
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1Threats

## DESCRIPTION

The Get-SentinelOneThreats cmdlet invokes the GET method of the /web/api/v2.1/threats endpoint (Get Threats)

Get data of threats that match the filter.
Best Practice: Use the filters.
Each threat gives a number of data lines that will quickly fill the page limit.
When response caching is enabled, a nonempty X-Use-Cache header permits cached pagination totals: fresh for 30 seconds, up to 300 seconds old during refresh.
Rows remain live; countOnly requests remain exact.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneThreats
```

Returns the result of the /web/api/v2.1/threats endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneThreats -AccountIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/threats endpoint limited to the defined AccountIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneThreats -AllResults
```

Returns every item from the /web/api/v2.1/threats endpoint by following the pagination cursor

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

### -AgentIds

List of Agent IDs.
Example: "225494730938493804,225494730938493915".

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

### -AgentIsActive

Include Agents currently connected to the Management Console

```yaml
Type: System.Boolean
DefaultValue: False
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

### -AgentMachineTypes

Include Agent machine types.
Example: "unknown".

Allowed values:
'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

```yaml
Type: System.String[]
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

### -AgentMachineTypesNin

Excluded Agent machine types.
Example: "unknown".

Allowed values:
'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentTagsData

Filter threats by assigned tags to the related agent.
Given in form of a JSON where each key represents a tag key, and each value represents a list of string values to filter by.
To filter by unassigned tag values, use __nin suffix in the tag key.
Example: "{"key1": ["value1_1", "value1_2"], "key2__nin": ["value2"]}".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 60
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentVersions

Include Agent versions.
Example: "2.5.1.1320".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentVersionsNin

Excluded Agent versions.
Example: "2.5.1.1320".

```yaml
Type: System.String[]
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

### -AnalystVerdicts

Filter threats by a specific analyst verdict.
Example: "true_positive,suspicious".

Allowed values:
'undefined', 'true_positive', 'false_positive', 'suspicious'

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

### -AnalystVerdictsNin

Exclude threats with specific analyst verdicts.
Example: "true_positive,suspicious".

Allowed values:
'undefined', 'true_positive', 'false_positive', 'suspicious'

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

### -AwsRoleContains

Free-text filter by aws role(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- awsRole__contains
ParameterSets:
- Name: (All)
  Position: 101
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AwsSecurityGroupsContains

Free-text filter by aws securityGroups(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- awsSecurityGroups__contains
ParameterSets:
- Name: (All)
  Position: 94
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AwsSubnetIdsContains

Free-text filter by aws subnet ids (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- awsSubnetIds__contains
ParameterSets:
- Name: (All)
  Position: 102
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AzureResourceGroupContains

Free-text filter by azure resource group(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- azureResourceGroup__contains
ParameterSets:
- Name: (All)
  Position: 103
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Classifications

List of threat classifications to search

```yaml
Type: System.String[]
DefaultValue: ''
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

### -ClassificationsNin

List of threat classifications not to search

```yaml
Type: System.String[]
DefaultValue: ''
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

### -ClassificationSources

Classification sources list.
Example: "Cloud".

Allowed values:
'Cloud', 'Behavioral', 'Static', 'Engine'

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

### -ClassificationSourcesNin

Classification sources list to exclude.
Example: "Cloud".

Allowed values:
'Cloud', 'Behavioral', 'Static', 'Engine'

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

### -CloudAccountContains

Free-text filter by cloud account (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudAccount__contains
ParameterSets:
- Name: (All)
  Position: 95
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudImageContains

Free-text filter by cloud image (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudImage__contains
ParameterSets:
- Name: (All)
  Position: 96
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudInstanceIdContains

Free-text filter by cloud instance id(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudInstanceId__contains
ParameterSets:
- Name: (All)
  Position: 97
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudInstanceSizeContains

Free-text filter by cloud instance size(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudInstanceSize__contains
ParameterSets:
- Name: (All)
  Position: 98
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudLocationContains

Free-text filter by cloud location (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudLocation__contains
ParameterSets:
- Name: (All)
  Position: 99
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudNetworkContains

Free-text filter by cloud network (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudNetwork__contains
ParameterSets:
- Name: (All)
  Position: 100
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudProvider

Agents from which cloud provider

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 92
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudProviderNin

Exclude Agents from these cloud provider

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 93
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CollectionIds

List of collection IDs to search.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
DefaultValue: ''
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

### -CommandLineArgumentsContains

Free-text filter by threat command line arguments (supports multiple values).
Example: "/usr/sbin/,wget".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- commandLineArguments__contains
ParameterSets:
- Name: (All)
  Position: 71
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ComputerNameContains

Free-text filter by computer name (supports multiple values).
Example: "john-office,WIN".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- computerName__contains
ParameterSets:
- Name: (All)
  Position: 66
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ConfidenceLevels

Filter threats by a specific confidence level.
Example: "malicious".

Allowed values:
'malicious', 'suspicious', 'n/a'

```yaml
Type: System.String[]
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

### -ConfidenceLevelsNin

Exclude threats with specific confidence level.
Example: "malicious".

Allowed values:
'malicious', 'suspicious', 'n/a'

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
  Position: 87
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
  Position: 88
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
  Position: 86
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ContentHashContains

Free-text filter by file content hash (supports multiple values).
Example: "5f09bcff3".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- contentHash__contains
ParameterSets:
- Name: (All)
  Position: 63
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ContentHashes

List of sha1 hashes to search for.
Example: "d,d,d,5,0,3,0,a,3,d,0,2,9,f,3,8,4,5,f,c,1,0,5,2,4,1,9,8,2,9,f,0,8,f,3,1,2,2,4,0".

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

### -CountsFor

comma-separated list of fields to be shown.
Example: "osTypes,machineTypes".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 90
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
  Position: 12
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
  Position: 14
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
  Position: 11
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
  Position: 13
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

### -DetectionAgentDomainContains

Free-text filter by Agent domain at detection time (supports multiple values).
Example: "sentinel,sentinelone.com".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionAgentDomain__contains
ParameterSets:
- Name: (All)
  Position: 70
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DetectionAgentVersionContains

Free-text filter by Agent version at detection time (supports multiple values).
Example: "1.1.1.1,2.2.".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectionAgentVersion__contains
ParameterSets:
- Name: (All)
  Position: 68
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DetectionEngines

Included engines.
Example: "reputation".

Allowed values:
'reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -DetectionEnginesNin

Excluded engines.
Example: "reputation".

Allowed values:
'reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents'

```yaml
Type: System.String[]
DefaultValue: ''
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

### -DisplayName

Display name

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

### -Engines

Included engines.
Example: "reputation".

Allowed values:
'reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents'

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

### -EnginesNin

Excluded engines.
Example: "reputation".

Allowed values:
'reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -ExternalTicketExists

The threat contains ticket number

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 57
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ExternalTicketIdContains

Free-text filter by the threat external ticket ID (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- externalTicketId__contains
ParameterSets:
- Name: (All)
  Position: 89
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ExternalTicketIds

External ticket ID for the threat

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 58
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -FailedActions

At least one action failed on the threat

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 54
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -FilePathContains

Free-text filter by file path (supports multiple values).
Example: "\MyUser\Downloads".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- filePath__contains
ParameterSets:
- Name: (All)
  Position: 65
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GcpServiceAccountContains

Free-text filter by gcp service account (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- gcpServiceAccount__contains
ParameterSets:
- Name: (All)
  Position: 104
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

### -HasAgentTags

Include only Threats whose Agent is assigned any tags if True, or none if False

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 61
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Ids

List of threat IDs.
Example: "225494730938493804,225494730938493915".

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

### -IncidentStatuses

Filter threats by a specific incident status.
Example: "unresolved,in_progress".

Allowed values:
'unresolved', 'in_progress', 'resolved'

```yaml
Type: System.String[]
DefaultValue: ''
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

### -IncidentStatusesNin

Exclude threats with specific incident statuses.
Example: "unresolved,in_progress".

Allowed values:
'unresolved', 'in_progress', 'resolved'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 52
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -InitiatedBy

Only include threats from specific initiating sources.
Example: "agent_policy,dv_command".

Allowed values:
'agent_policy', 'full_disk_scan', 'sentinelctl', 'dv_command', 'console_api', 'on_demand_scan', 'star_active', 'star_manual', 'cloud_detection', 'threat_intelligence', 'watchtower_cloud_detection', 'informational_alert_mitigation'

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

### -InitiatedByNin

Exclude threats with specific initiating sources.
Example: "agent_policy,dv_command".

Allowed values:
'agent_policy', 'full_disk_scan', 'sentinelctl', 'dv_command', 'console_api', 'on_demand_scan', 'star_active', 'star_manual', 'cloud_detection', 'threat_intelligence', 'watchtower_cloud_detection', 'informational_alert_mitigation'

```yaml
Type: System.String[]
DefaultValue: ''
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

### -InitiatedByUsernameContains

Free-text filter by the username that initiated that threat (supports multiple values).
Example: "John,John Doe".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- initiatedByUsername__contains
ParameterSets:
- Name: (All)
  Position: 72
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sClusterNameContains

Free-text filter by the endpoint Kubernetes cluster name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sClusterName__contains
ParameterSets:
- Name: (All)
  Position: 77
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
  Position: 83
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
  Position: 82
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
  Position: 81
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
  Position: 80
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sNodeLabelsContains

Free-text filter by the endpoint Kubernetes node labels (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sNodeLabels__contains
ParameterSets:
- Name: (All)
  Position: 79
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sNodeNameContains

Free-text filter by the endpoint Kubernetes node name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sNodeName__contains
ParameterSets:
- Name: (All)
  Position: 78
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
  Position: 85
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sPodNameContains

Free-text filter by the endpoint Kubernetes pod name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sPodName__contains
ParameterSets:
- Name: (All)
  Position: 84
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

### -MitigatedPreemptively

If the threat was detected pre-execution or post-execution

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 59
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -MitigationStatuses

Filter threats by a specific status.
Example: "not_mitigated".

Allowed values:
'not_mitigated', 'mitigated', 'marked_as_benign'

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

### -MitigationStatusesNin

Filter threats not by a specific status.
Example: "not_mitigated".

Allowed values:
'not_mitigated', 'mitigated', 'marked_as_benign'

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

### -NoteExists

The threat contains at least one note

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 53
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OriginatedProcessContains

Free-text filter by the originated process name of the threat (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- originatedProcess__contains
ParameterSets:
- Name: (All)
  Position: 74
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsArchs

Included OS Architectures.
Example: "32 bit".

Allowed values:
'32 bit', '64 bit', 'ARM64'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -OsNames

Defines the osNames value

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

### -OsNamesNin

Defines the osNamesNin value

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

### -OsTypes

Included OS types.
Example: "windows_legacy".

Allowed values:
'windows_legacy', 'macos', 'linux', 'windows'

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

### -OsTypesNin

Excluded OS types.
Example: "windows_legacy".

Allowed values:
'windows_legacy', 'macos', 'linux', 'windows'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -PendingActions

At least one action is pending for the Agent for the threat

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 56
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PublisherNameContains

Free-text filter by threat's publisher name (supports multiple values).
Example: "GOOGLE,Apple Inc.".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- publisherName__contains
ParameterSets:
- Name: (All)
  Position: 75
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Query

Full text search for fields: threat_details, content_hash, computer_name, file_path, uuid, detection_agent_version, realtime_agent_version, detection_agent_domain, command_line_arguments, initiated_by_username, storyline, originated_process, k8s_cluster_name, k8s_node_name, k8s_node_labels, k8s_namespace_name, k8s_namespace_labels, k8s_controller_name, k8s_controller_labels, k8s_pod_name, k8s_pod_labels, container_name, container_image_name, container_labels, external_ticket_id

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 62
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

### -RealtimeAgentVersionContains

Free-text filter by Agent version at current time (supports multiple values).
Example: "1.1.1.1,2.2.".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- realtimeAgentVersion__contains
ParameterSets:
- Name: (All)
  Position: 69
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RebootRequired

A reboot is required on any endpoint for at least one action on the threat

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 55
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Resolved

This is used for backward-compatibility with API 2.0.

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 91
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SignerIdentityContains

Free-text filter by threat's signer identity (certificate ID) (supports multiple values).
Example: "3BDA323E552DB1FDC0A9DD871E8CADDA2FCBB419".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- signerIdentity__contains
ParameterSets:
- Name: (All)
  Position: 76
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

Allowed values:
'id', 'createdAt', 'updatedAt', 'mitigationStatus', 'fileDisplayName', 'agentVersion', 'agentMachineType', 'siteId', 'siteName', 'agentComputerName', 'filePath', 'contentHash', 'collectionId', 'classification', 'createdDate', 'cloudAccount', 'cloudImage', 'cloudInstanceId', 'cloudInstanceSize', 'cloudLocation', 'cloudNetwork'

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

### -StorylineContains

Free-text filter by threat storyline (supports multiple values).
Example: "0000C2E97648,0006FC73-77B4-470F-AAC7-".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- storyline__contains
ParameterSets:
- Name: (All)
  Position: 73
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Storylines

List of Agent context to search for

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

### -ThreatDetailsContains

Free-text filter by threat details(supports multiple values).
Example: "malware.exe,virus.exe".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- threatDetails__contains
ParameterSets:
- Name: (All)
  Position: 64
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -UpdatedAtGt

Updated at greater than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__gt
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

### -UpdatedAtGte

Updated at greater or equal than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__gte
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

### -UpdatedAtLt

Updated at lesser than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__lt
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

### -UpdatedAtLte

Updated at lesser or equal than.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__lte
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

### -UuidContains

Free-text filter by Agent UUID (supports multiple values).
Example: "e92-01928,b055".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- uuid__contains
ParameterSets:
- Name: (All)
  Position: 67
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

Endpoint : GET /web/api/v2.1/threats
Required permissions : Threats.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreats.html)

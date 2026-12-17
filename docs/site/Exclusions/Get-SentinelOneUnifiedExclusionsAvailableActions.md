---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Exclusions
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Get-SentinelOneUnifiedExclusionsAvailableActions.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneUnifiedExclusionsAvailableActions
---

# Get-SentinelOneUnifiedExclusionsAvailableActions

## SYNOPSIS

Get Exclusion Actions

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneUnifiedExclusionsAvailableActions [-Create] <bool> [[-Skip] <long>] [[-Limit] <long>]
 [[-Cursor] <string>] [[-CountOnly] <bool>] [[-SkipCount] <bool>] [[-SortBy] <string>]
 [[-SortOrder] <string>] [[-AccountIds] <string[]>] [[-SiteIds] <string[]>] [[-GroupIds] <string[]>]
 [[-Tenant] <bool>] [[-Ids] <string[]>] [[-IdsNin] <string[]>] [[-ExclusionIdentifier] <string>]
 [[-CreatedAtLt] <string>] [[-CreatedAtLte] <string>] [[-CreatedAtGt] <string>]
 [[-CreatedAtGte] <string>] [[-CreatedAtBetween] <string>] [[-UpdatedAtLt] <string>]
 [[-UpdatedAtLte] <string>] [[-UpdatedAtGt] <string>] [[-UpdatedAtGte] <string>]
 [[-UpdatedAtBetween] <string>] [[-OsTypes] <string[]>] [[-Source] <string[]>]
 [[-UserIds] <string[]>] [[-ModeType] <string[]>] [[-MenuType] <string[]>]
 [[-NotRecommended] <string[]>] [[-Warnings] <string[]>] [[-PathExclusionTypes] <string[]>]
 [[-ThreatType] <string[]>] [[-Engines] <string[]>] [[-InteractionLevel] <string[]>]
 [[-IncludeParents] <bool>] [[-IncludeChildren] <bool>] [[-Imported] <bool>]
 [[-Conditions] <string[]>] [[-ChildProcess] <bool>] [[-ChildProcessIn] <string[]>]
 [[-InAppInventory] <bool>] [[-ExclusionNameContains] <string[]>]
 [[-ApplicationNameContains] <string[]>] [[-ValueContains] <string[]>]
 [[-PodNameContains] <string[]>] [[-ContainerNameContains] <string[]>]
 [[-NamespaceContains] <string[]>] [[-Sha256ImageContains] <string[]>]
 [[-FullImageNameContains] <string[]>] [[-LabelsKeyContains] <string[]>]
 [[-LabelsValueContains] <string[]>] [[-CmdlineValueContains] <string[]>]
 [[-PathValueContains] <string[]>] [[-DescriptionContains] <string[]>] [[-UserContains] <string[]>]
 [[-CreatorContains] <string[]>] [[-ScopePathContains] <string[]>] [[-Tags] <string>]
 [[-HasTags] <bool>] [[-TagIds] <string[]>] [[-CountsFor] <string>] [[-TagsByGroup] <string>]
 [[-HasTagsByGroup] <bool>] [[-LastHitLt] <string>] [[-LastHitLte] <string>]
 [[-LastHitBetween] <string>] [[-Hits30dBetween] <string>] [[-Hits90dBetween] <string>]
 [[-HitsAllTimeBetween] <string>] [[-HygieneFindings] <string[]>] [[-SelectAll] <bool>]
 [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1UnifiedExclusionsAvailableActions

## DESCRIPTION

The Get-SentinelOneUnifiedExclusionsAvailableActions cmdlet invokes the GET method of the /web/api/v2.1/unified-exclusions/available-actions endpoint (Get Exclusion Actions)

Get a list of available actions for exclusions that match the filter criteria.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneUnifiedExclusionsAvailableActions -Create $true
```

Returns the result of the /web/api/v2.1/unified-exclusions/available-actions endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneUnifiedExclusionsAvailableActions -Create $true -AccountIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/unified-exclusions/available-actions endpoint limited to the defined AccountIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneUnifiedExclusionsAvailableActions -Create $true -AllResults
```

Returns every item from the /web/api/v2.1/unified-exclusions/available-actions endpoint by following the pagination cursor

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
  Position: 8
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

### -ApplicationNameContains

Free-text filter by application name.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- applicationName__contains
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

### -ChildProcess

Indicates if the exclusion applies to child processes or not.
You can filter by this.
Include "N/A" to also match exclusions this field doesn't apply to.

```yaml
Type: System.Boolean
DefaultValue: False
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

### -ChildProcessIn

List of child-process values to filter by, e.g.
True,False,N/A.
Prefer this over the singular childProcess param when N/A must be included.
Example: "True".

Allowed values:
'True', 'False', 'N/A'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- childProcess__in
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

### -CmdlineValueContains

Free-text filter by nested cmdline value.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cmdlineValue__contains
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

### -Conditions

List of conditions to filter by.
Example: "white_hash".

Allowed values:
'white_hash', 'path', 'certificate', 'file_type', 'browser', 'commandline', 'container_native', 'user', 'host', 'process'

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

### -ContainerNameContains

Free-text filter by container name.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- containerName__contains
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
  Position: 4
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
Example: "threatType,interactionLevel".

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

### -Create

Create

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CreatedAtBetween

Date range for creation time (format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978890136-1514978650130".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__between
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

### -CreatedAtGt

Created after this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__gt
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

### -CreatedAtGte

Created after or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__gte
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

### -CreatedAtLt

Created before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__lt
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

### -CreatedAtLte

Created before or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__lte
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

### -CreatorContains

Free-text filter by creator name.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- creator__contains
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
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DescriptionContains

Free-text filter by description.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- description__contains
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

### -Engines

List of engines to filter by.
Include "N/A" to also match exclusions this field doesn't apply to.
Example: "suppress".

Allowed values:
'suppress', 'suppress_dfi_only', 'suppress_dynamic_only', 'suppress_app_control', 'suppress_drift_detection', 'ad_secure_ep', 'N/A'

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

### -ExclusionIdentifier

Filter by the stable exclusion identifier.

```yaml
Type: System.String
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

### -ExclusionNameContains

Free-text filter by exclusion name.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- exclusionName__contains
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

### -FullImageNameContains

Free-text filter by full image URI.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- fullImageName__contains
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
  Position: 10
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -HasTags

Include only Exclusions that have any tags assigned if True, or none if False

```yaml
Type: System.Boolean
DefaultValue: False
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

### -HasTagsByGroup

Include Exclusions that have any tags assigned if True, or none if False

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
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

### -Hits30dBetween

Inclusive range for number of hits within the past 30 days.
Example: "6-9".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- hits30d__between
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

### -Hits90dBetween

Inclusive range for number of hits within the past 90 days.
Example: "13-37".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- hits90d__between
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

### -HitsAllTimeBetween

Inclusive range for all-time number of hits.
Example: "678-9998212".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- hitsAllTime__between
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

### -HygieneFindings

List of hygiene findings to filter by.
Matches exclusions that have ANY (not all) of the given findings.
In addition to the stored finding values (RISKY, REDUNDANT, STALE), accepts the HEALTHY sentinel, which matches exclusions with an empty hygieneFindings array.
Example: "RISKY".

Allowed values:
'RISKY', 'REDUNDANT', 'STALE', 'HEALTHY'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -Ids

List of IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

### -IdsNin

List of IDs to exclude from filter.
Example: "225494730938493804,225494730938493915".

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

### -Imported

Indicates if the exclusion was imported by a bulk operation or not.
You can filter by this.

```yaml
Type: System.Boolean
DefaultValue: False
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

### -InAppInventory

Indicates if the exclusion is related to an application found in the scope's Application Inventory or not.
You can filter by this.

```yaml
Type: System.Boolean
DefaultValue: False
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

### -IncludeChildren

Return filters from children scope levels (Default: false).

```yaml
Type: System.Boolean
DefaultValue: False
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

### -IncludeParents

Return filters from parent scope levels (Default: false).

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

### -InteractionLevel

List of interaction levels to filter by.
Include "N/A" to also match exclusions this field doesn't apply to.
Example: "disable_all_monitors".

Allowed values:
'disable_all_monitors', 'disable_in_process_monitor', 'identity_only', 'N/A'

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

### -LabelsKeyContains

Free-text filter by label key.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- labelsKey__contains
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

### -LabelsValueContains

Free-text filter by label value.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- labelsValue__contains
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

### -LastHitBetween

Date range for update time (format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1775676749738-1775676848156".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastHit__between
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

### -LastHitLt

Last hit before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastHit__lt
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

### -LastHitLte

Last hit before or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastHit__lte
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
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -MenuType

Page-scope (left-menu) exclusion grouping, e.g.
'endpoint' (which covers suppression + agent_interoperability).
Combined with modeType (the in-table filter) by intersection.
Sending modeType alone keeps the previous behaviour.
Example: "all".

Allowed values:
'all', 'suppression', 'agent_interoperability', 'binary_vault', 'endpoint'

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

### -ModeType

List of Exclusion Type to filter by: suppression, agent_interoperability, or binary_vault.
Include "N/A" to also match exclusions this field doesn't apply to.
Example: "all".

Allowed values:
'all', 'suppression', 'agent_interoperability', 'binary_vault', 'endpoint', 'N/A'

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

### -NamespaceContains

Free-text filter by namespace.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- namespace__contains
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

### -NotRecommended

List of recommendations to filter by.
Example: "Not recommended".

Allowed values:
'Not recommended', 'Not allowed', 'NONE', 'duplicated_value_sha1', 'duplicated_value_sha256', 'duplicated_value_sha1_sha256', 'Duplication'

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

### -OsTypes

List of OS types to filter by.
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
  Position: 25
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PathExclusionTypes

List of excluded paths in an exclusion to filter by.
Applies only to EDR exclusions of type path.
Include "N/A" to also match exclusions this field doesn't apply to.
Example: "file".

Allowed values:
'file', 'folder', 'subfolders', 'N/A'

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

### -PathValueContains

Free-text filter by nested path value.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- pathValue__contains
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

### -PodNameContains

Free-text filter by pod name.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- podName__contains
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

### -ScopePathContains

Free-text filter by scope path.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- scopePath__contains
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

### -SelectAll

When true, calculate actions for all exclusions matching filters (not just selected IDs).

Default value: False

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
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

### -Sha256ImageContains

Free-text filter by SHA-256 of an image.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- sha256Image__contains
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
  Position: 9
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
  Position: 1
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
  Position: 5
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
'id', 'createdAt', 'updatedAt', 'source', 'description', 'osType', 'scope', 'userName', 'creatorName', 'scopePath', 'notRecommended', 'interactionLevel', 'childProcess', 'reason', 'user', 'threatType', 'engines', 'exclusionName', 'modeType', 'inAppInventory', 'lastHit', 'hits30d', 'hits90d', 'hitsAllTime', 'hygieneFindings'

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
  Position: 7
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Source

List sources to filter by.
Example: "user".

Allowed values:
'user', 'cloud', 'action_from_threat', 'catalog', 'performance_insight'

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

### -TagIds

List of tag IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
DefaultValue: ''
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

### -Tags

Filter exclusions by their assigned tags.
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
  Position: 59
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -TagsByGroup

Group exclusions by their assigned tags.
Given in form of a JSON where each key represents a tag key, and each value represents a list of string values to filter by.
.
Example: "{"key1": ["value1_1", "value1_2"], "key2": ["value2"]}".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -Tenant

Indicates a tenant scope request

```yaml
Type: System.Boolean
DefaultValue: False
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

### -ThreatType

List of threat types to filter by.
Example: "EDR".

Allowed values:
'EDR', 'IDR'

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

### -UpdatedAtBetween

Date range for update time (format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978890136-1514978650130".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__between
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

### -UpdatedAtGt

Updated after this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__gt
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

### -UpdatedAtGte

Updated after or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__gte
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

### -UpdatedAtLt

Updated before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__lt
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

### -UpdatedAtLte

Updated before or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__lte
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

### -UserContains

Free-text filter by username.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- user__contains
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

### -UserIds

List of user IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

### -ValueContains

Free-text filter by value.

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- value__contains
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

### -Warnings

List of warnings to filter by.
Example: "Not allowed".

Allowed values:
'Not allowed', 'Not recommended', 'Duplication', 'NONE'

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/unified-exclusions/available-actions
Required permissions : Exclusions.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Get-SentinelOneUnifiedExclusionsAvailableActions.html)

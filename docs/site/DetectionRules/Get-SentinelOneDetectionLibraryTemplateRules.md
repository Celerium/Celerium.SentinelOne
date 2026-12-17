---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DetectionRules
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibraryTemplateRules.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneDetectionLibraryTemplateRules
---

# Get-SentinelOneDetectionLibraryTemplateRules

## SYNOPSIS

Get Template Detection Rules

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneDetectionLibraryTemplateRules [[-Skip] <long>] [[-Limit] <long>] [[-Cursor] <string>]
 [[-CountOnly] <bool>] [[-SkipCount] <bool>] [[-PlatformRuleIds] <string[]>]
 [[-ExcludeIds] <string[]>] [[-ScopeId] <string>] [[-ScopeLevel] <string>]
 [[-Severities] <string[]>] [[-AttackSurfaces] <string[]>] [[-Sources] <string[]>]
 [[-Statuses] <string[]>] [[-StatusReasons] <string[]>] [[-MitreTactics] <string[]>]
 [[-S1qlContains] <string>] [[-DescriptionContains] <string>] [[-RuleNameSubstring] <string>]
 [[-Tags] <string[]>] [[-Categories] <string[]>] [[-HideQuery] <string>] [[-Labels] <string[]>]
 [[-ActiveResponse] <bool>] [[-MdrCoverage] <string[]>] [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1DetectionLibraryTemplateRules

## DESCRIPTION

The Get-SentinelOneDetectionLibraryTemplateRules cmdlet invokes the GET method of the /web/api/v2.1/detection-library/template-rules endpoint (Get Template Detection Rules)

Return Template Detection Rules for the given scope

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneDetectionLibraryTemplateRules
```

Returns the result of the /web/api/v2.1/detection-library/template-rules endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneDetectionLibraryTemplateRules -Limit 10
```

Returns the result of the /web/api/v2.1/detection-library/template-rules endpoint limited to the defined number of items

### EXAMPLE 3

```powershell
Get-SentinelOneDetectionLibraryTemplateRules -AllResults
```

Returns every item from the /web/api/v2.1/detection-library/template-rules endpoint by following the pagination cursor

## PARAMETERS

### -ActiveResponse

The active response status for the rule.

```yaml
Type: System.Boolean
DefaultValue: False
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

### -AttackSurfaces

To filter by attack surfaces associated with the rule.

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

### -Categories

Categories.
Example: "Events".

Allowed values:
'Events', 'Correlation', 'UEBAFirstSeen', 'Scheduled'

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

### -DescriptionContains

To filter by a substring of the rule description

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- description__contains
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

### -ExcludeIds

List of entity ids to exclude from select_all.
Example: "225494730938493804,225494730938493915".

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

### -HideQuery

To filter by hideQuery of the rule params.
Example: "Shown".

Allowed values:
'Shown', 'Hidden'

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

### -Labels

To filter by labels.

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

### -MdrCoverage

To filter by MDR coverage labels associated with the rule.

Allowed values:
'noMdrCoverage', 'vigilanceMdr', 'singularityWayfinderMdr'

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

### -MitreTactics

To filter by sources associated with the rule.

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

### -PlatformRuleIds

platform rule ids.
Example: "225494730938493804,225494730938493915".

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

### -RuleNameSubstring

To filter by a substring of the rule name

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

### -S1qlContains

To filter by a substring of the query content

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- s1ql__contains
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

### -ScopeId

The Account, Site, or Group ID, depending on the scope.
Null if the scope is Global.
Example: "225494730938493804".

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

### -ScopeLevel

To filter by scope, enter one or more scopes, separated by commas.
Example: "site".

Allowed values:
'site', 'account', 'group', 'global'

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

### -Severities

Severities.
Example: "Info".

Allowed values:
'Info', 'Low', 'Medium', 'High', 'Critical'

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

### -Sources

To filter by sources associated with the rule.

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

### -Statuses

Statuses.
Example: "Activating".

Allowed values:
'Activating', 'Active', 'Disabling', 'Disabled'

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

### -StatusReasons

To filter by the rule status reason (matches rules whose status reason is any of the given values).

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

### -Tags

To filter by tags associated with the rule.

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/detection-library/template-rules
Required permissions : Custom Rules.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibraryTemplateRules.html)

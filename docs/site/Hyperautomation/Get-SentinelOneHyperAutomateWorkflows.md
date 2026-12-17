---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Hyperautomation
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflows.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneHyperAutomateWorkflows
---

# Get-SentinelOneHyperAutomateWorkflows

## SYNOPSIS

List all workflows

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneHyperAutomateWorkflows [[-Integrations] <string>] [[-TriggerTypes] <string>]
 [[-CoreActions] <string>] [[-States] <string>] [[-ScopeIds] <string>] [[-Limit] <long>]
 [[-Skip] <long>] [[-IsSnippet] <bool>] [[-NameContains] <string>] [[-DescriptionContains] <string>]
 [[-ActionNameContains] <string>] [[-NameEq] <string>] [[-Tags] <string>] [[-SortBy] <string>]
 [[-SortOrder] <string>] [[-Cursor] <string>] [[-Oversight] <bool>] [[-WorkflowIds] <string>]
 [[-GroupIds] <string>] [[-SiteIds] <string>] [[-AccountIds] <string>] [[-Cicdschema] <string>]
 [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1HyperAutomateWorkflows

## DESCRIPTION

The Get-SentinelOneHyperAutomateWorkflows cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflows endpoint (List all workflows)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneHyperAutomateWorkflows
```

Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflows endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneHyperAutomateWorkflows -SiteIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflows endpoint limited to the defined SiteIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneHyperAutomateWorkflows -AllResults
```

Returns every item from the /web/api/v2.1/hyper-automate/api/public/workflows endpoint by following the pagination cursor

## PARAMETERS

### -AccountIds

Defines the accountIds value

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

### -ActionNameContains

Defines the action_name__contains value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- action_name__contains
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

### -Cicdschema

Defines the cicdschema value

```yaml
Type: System.String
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

### -CoreActions

Defines the core_actions value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- core_actions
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

Base64-url-encoded cursor for cursor-based pagination.
Omit on the first request or pass the literal string '"null"'; on subsequent requests, pass the 'pagination.nextCursor' value returned by the previous response.
When 'nextCursor' is the literal string '"null"', the end of the result set has been reached.

Requires 'sortBy' to be set; 'sortBy' and 'sortOrder' (default 'ASC') must match the values used when the cursor was issued, otherwise the request fails with HTTP 400.
A malformed cursor returns HTTP 400 'invalid cursor'.
The query filters must be preserved across multiple requests fetching subsequent pages.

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

### -DescriptionContains

Defines the description__contains value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- description__contains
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

Defines the groupIds value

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

### -Integrations

Defines the integrations value

```yaml
Type: System.String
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

### -IsSnippet

Defines the is_snippet value

Default value: False

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases:
- is_snippet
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

### -Limit

Defines the limit value

Default value: 10

```yaml
Type: System.Int64
DefaultValue: 0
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

### -NameContains

Defines the name__contains value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- name__contains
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

### -NameEq

Defines the name__eq value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- name__eq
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

### -Oversight

Defines the oversight value

Default value: True

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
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

### -ScopeIds

Defines the scope_ids value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- scope_ids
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

### -SiteIds

Defines the siteIds value

```yaml
Type: System.String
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

### -Skip

Defines the skip value

Default value: 0

```yaml
Type: System.Int64
DefaultValue: 0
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

### -SortBy

Defines the sortBy value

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

### -SortOrder

Defines the sortOrder value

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

### -States

Defines the states value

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

### -Tags

Defines the tags value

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

### -TriggerTypes

Defines the trigger_types value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- trigger_types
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

### -WorkflowIds

Defines the workflow_ids value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- workflow_ids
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflows
Required permissions : Hyper Automate.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflows.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Hyperautomation
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflowExecution.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneHyperAutomateWorkflowExecution
---

# Get-SentinelOneHyperAutomateWorkflowExecution

## SYNOPSIS

List all workflow executions / Get a workflow execution by its ID

## SYNTAX

### List (Default)

```
Get-SentinelOneHyperAutomateWorkflowExecution [-TriggerTypes <string>] [-States <string>]
 [-ScopeIds <string>] [-VersionsCount <string>] [-CreatedAtGte <string>] [-CreatedAtLt <string>]
 [-Limit <long>] [-Skip <long>] [-WorkflowNameContains <string>] [-Integrations <string>]
 [-WorkflowId <string>] [-IsSnippet <bool>] [-Tags <string>] [-SortBy <string>]
 [-SortOrder <string>] [-Cursor <string>] [-GroupIds <string>] [-SiteIds <string>]
 [-AccountIds <string>] [-Cicdschema <string>] [-AllResults] [-Raw] [<CommonParameters>]
```

### ById

```
Get-SentinelOneHyperAutomateWorkflowExecution [-WorkflowExecutionId] <string> [-GroupIds <string>]
 [-SiteIds <string>] [-AccountIds <string>] [-Cicdschema <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1HyperAutomateWorkflowExecution
  - Get-S1HyperAutomateWorkflowExecutionById
  - Get-SentinelOneHyperAutomateWorkflowExecutionById

## DESCRIPTION

Parameter set [ List ] - The Get-SentinelOneHyperAutomateWorkflowExecution cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflow-execution endpoint (List all workflow executions)

Parameter set [ ById ] - The Get-SentinelOneHyperAutomateWorkflowExecution cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflow-execution/{workflow_execution_id} endpoint (Get a workflow execution by its ID)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneHyperAutomateWorkflowExecution
```

Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-execution endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneHyperAutomateWorkflowExecution -SiteIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-execution endpoint limited to the defined SiteIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneHyperAutomateWorkflowExecution -AllResults
```

Returns every item from the /web/api/v2.1/hyper-automate/api/public/workflow-execution endpoint by following the pagination cursor

### EXAMPLE 4

```powershell
Get-SentinelOneHyperAutomateWorkflowExecution -WorkflowExecutionId '00000000-0000-0000-0000-000000000000'
```

Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-execution/{workflow_execution_id} endpoint

### EXAMPLE 5

```powershell
Get-SentinelOneHyperAutomateWorkflowExecution -WorkflowExecutionId '00000000-0000-0000-0000-000000000000' -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-execution/{workflow_execution_id} endpoint limited to the defined SiteIds scope

## PARAMETERS

### -AccountIds

Defines the accountIds value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
  Position: Named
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
- Name: List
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
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CreatedAtGte

Defines the created_at__gte value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- created_at__gte
ParameterSets:
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CreatedAtLt

Defines the created_at__lt value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- created_at__lt
ParameterSets:
- Name: List
  Position: Named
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
- Name: List
  Position: Named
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
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
  Position: Named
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
- Name: List
  Position: Named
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
- Name: List
  Position: Named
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
- Name: List
  Position: Named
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
- Name: List
  Position: Named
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
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
  Position: Named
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
- Name: List
  Position: Named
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
- Name: List
  Position: Named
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
- Name: List
  Position: Named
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
- Name: List
  Position: Named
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
- Name: List
  Position: Named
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
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -VersionsCount

Defines the versions_count value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- versions_count
ParameterSets:
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WorkflowExecutionId

Defines the workflow_execution_id value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- workflow_execution_id
ParameterSets:
- Name: ById
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WorkflowId

Defines the workflow_id value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- workflow_id
ParameterSets:
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WorkflowNameContains

Defines the workflow_name__contains value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- workflow_name__contains
ParameterSets:
- Name: List
  Position: Named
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflow-execution
Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflow-execution/{workflow_execution_id}
Required permissions : Hyper Automate.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflowExecution.html)

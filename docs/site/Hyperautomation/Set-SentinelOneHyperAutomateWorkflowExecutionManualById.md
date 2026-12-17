---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Hyperautomation
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateWorkflowExecutionManualById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneHyperAutomateWorkflowExecutionManualById
---

# Set-SentinelOneHyperAutomateWorkflowExecutionManualById

## SYNOPSIS

Trigger a workflow that uses a manual trigger or a scheduled trigger

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneHyperAutomateWorkflowExecutionManualById [-WorkflowId] <string> [-VersionId] <string>
 -Data <Object> [-GroupIds <string>] [-SiteIds <string>] [-AccountIds <string>]
 [-Cicdschema <string>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1HyperAutomateWorkflowExecutionManualById

## DESCRIPTION

The Set-SentinelOneHyperAutomateWorkflowExecutionManualById cmdlet invokes the POST method of the /web/api/v2.1/hyper-automate/api/public/workflow-execution/manual/{workflow_id}/{version_id} endpoint (Trigger a workflow that uses a manual trigger or a scheduled trigger)

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneHyperAutomateWorkflowExecutionManualById -WorkflowId '00000000-0000-0000-0000-000000000000' -VersionId '00000000-0000-0000-0000-000000000000' -Data @{ data = @{} } -WhatIf
```

Shows the POST request to the /web/api/v2.1/hyper-automate/api/public/workflow-execution/manual/{workflow_id}/{version_id} endpoint without sending it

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
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Data

Defines the request body.
Accepts a hashtable, an object, or a JSON string

Body properties:
- data (object)
    Properties: is_downstream_execution, is_snippet_execution, parent_execution_id, payload, singularity_response_event_dedup_id, singularity_response_event_id, singularity_response_event_type, singularity_response_execution_source
- filter (object)
    Properties: type, value

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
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

### -SiteIds

Defines the siteIds value

```yaml
Type: System.String
DefaultValue: ''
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

### -VersionId

Defines the version_id value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- version_id
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

### -WorkflowId

Defines the workflow_id value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- workflow_id
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

Endpoint : POST /web/api/v2.1/hyper-automate/api/public/workflow-execution/manual/{workflow_id}/{version_id}
Required permissions : Hyper Automate.workflowsRun


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateWorkflowExecutionManualById.html)

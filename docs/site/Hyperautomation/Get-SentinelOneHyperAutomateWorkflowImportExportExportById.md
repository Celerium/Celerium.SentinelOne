---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Hyperautomation
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflowImportExportExportById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneHyperAutomateWorkflowImportExportExportById
---

# Get-SentinelOneHyperAutomateWorkflowImportExportExportById

## SYNOPSIS

Export workflow

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneHyperAutomateWorkflowImportExportExportById [-WorkflowId] <string>
 [-VersionId] <string> [-GroupIds <string>] [-SiteIds <string>] [-AccountIds <string>]
 [-Cicdschema <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1HyperAutomateWorkflowImportExportExportById

## DESCRIPTION

The Get-SentinelOneHyperAutomateWorkflowImportExportExportById cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export/{workflow_id}/{version_id} endpoint (Export workflow)

Export a specific workflow version.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneHyperAutomateWorkflowImportExportExportById -WorkflowId '00000000-0000-0000-0000-000000000000' -VersionId '00000000-0000-0000-0000-000000000000'
```

Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export/{workflow_id}/{version_id} endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneHyperAutomateWorkflowImportExportExportById -WorkflowId '00000000-0000-0000-0000-000000000000' -VersionId '00000000-0000-0000-0000-000000000000' -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export/{workflow_id}/{version_id} endpoint limited to the defined SiteIds scope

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

Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export/{workflow_id}/{version_id}
Required permissions : Hyper Automate.workflowsExport


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflowImportExportExportById.html)

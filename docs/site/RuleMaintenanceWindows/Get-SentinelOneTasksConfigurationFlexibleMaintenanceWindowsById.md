---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RuleMaintenanceWindows
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RuleMaintenanceWindows/Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById
---

# Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById

## SYNOPSIS

Get Rule Maintenance Window

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById [-WindowId] <string>
 -TaskType <string> [-AccountIds <string[]>] [-SiteIds <string[]>] [-GroupIds <string[]>]
 [-Tenant <bool>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1TasksConfigurationFlexibleMaintenanceWindowsById

## DESCRIPTION

The Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById cmdlet invokes the GET method of the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id} endpoint (Get Rule Maintenance Window)

Get a rule-level maintenance window by id.
Scope-level windows are rejected.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById -WindowId '1234567890' -TaskType 'agents_upgrade'
```

Returns the result of the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id} endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById -WindowId '1234567890' -TaskType 'agents_upgrade' -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id} endpoint limited to the defined AccountIds scope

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

List of Group IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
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

List of Site IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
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

### -TaskType

Task type.
Example: "agents_upgrade".

Allowed values:
'agents_upgrade', 'agent_version_change', 'auto_deploy', 'script_execution', 'cis_scan', 'gad', 'forensics_collection'

```yaml
Type: System.String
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

### -Tenant

Indicates a tenant scope request

```yaml
Type: System.Boolean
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

### -WindowId

Rule maintenance window ID.
Example: "['225494730938493804']".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- window_id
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

Endpoint : GET /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id}
Required permissions : Upgrade Policy.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RuleMaintenanceWindows/Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById.html)

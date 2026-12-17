---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Tasks
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Tasks/Get-SentinelOneTasksConfigurationFlexible.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneTasksConfigurationFlexible
---

# Get-SentinelOneTasksConfigurationFlexible

## SYNOPSIS

Get Task Configuration (Flexible MW)

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneTasksConfigurationFlexible [-TaskType] <string> [[-AccountIds] <string[]>]
 [[-SiteIds] <string[]>] [[-GroupIds] <string[]>] [[-Tenant] <bool>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1TasksConfigurationFlexible

## DESCRIPTION

The Get-SentinelOneTasksConfigurationFlexible cmdlet invokes the GET method of the /web/api/v2.1/tasks-configuration/flexible endpoint (Get Task Configuration (Flexible MW))

Get task configuration with flexible maintenance window format.
Returns policy_payload when flexible MW is configured.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneTasksConfigurationFlexible -TaskType 'agents_upgrade'
```

Returns the result of the /web/api/v2.1/tasks-configuration/flexible endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneTasksConfigurationFlexible -TaskType 'agents_upgrade' -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/tasks-configuration/flexible endpoint limited to the defined AccountIds scope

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
  Position: 1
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
  Position: 3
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
  Position: 2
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
  Position: 0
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
  Position: 4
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

Endpoint : GET /web/api/v2.1/tasks-configuration/flexible
Required permissions : Upgrade Policy.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Tasks/Get-SentinelOneTasksConfigurationFlexible.html)

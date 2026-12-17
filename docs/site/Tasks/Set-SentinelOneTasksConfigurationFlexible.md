---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Tasks
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Tasks/Set-SentinelOneTasksConfigurationFlexible.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneTasksConfigurationFlexible
---

# Set-SentinelOneTasksConfigurationFlexible

## SYNOPSIS

Update Task Configuration (Flexible MW)

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneTasksConfigurationFlexible [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1TasksConfigurationFlexible

## DESCRIPTION

The Set-SentinelOneTasksConfigurationFlexible cmdlet invokes the PUT method of the /web/api/v2.1/tasks-configuration/flexible endpoint (Update Task Configuration (Flexible MW))

Update task configuration with flexible maintenance window format.
Requires mw_aup_advanced_flexibility or mw_lsu_advanced_flexibility global switch.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneTasksConfigurationFlexible -WhatIf
```

Shows the PUT request to the /web/api/v2.1/tasks-configuration/flexible endpoint without sending it

## PARAMETERS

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
- data (object) - Data
    Properties: active, end, frequency, inheritParentConcurrencyConfig, inheritParentMaintenanceConfig, interval, maxConcurrent, rules, startsOn, timezone
- filter (object) - Filter
    Properties: accountIds, groupIds, siteIds, taskType, tenant

```yaml
Type: System.Object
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : PUT /web/api/v2.1/tasks-configuration/flexible
Required permissions : Upgrade Policy.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Tasks/Set-SentinelOneTasksConfigurationFlexible.html)

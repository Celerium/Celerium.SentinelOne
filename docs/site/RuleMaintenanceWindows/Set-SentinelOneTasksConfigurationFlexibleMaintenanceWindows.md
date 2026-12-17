---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RuleMaintenanceWindows
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RuleMaintenanceWindows/Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows
---

# Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows

## SYNOPSIS

Create Rule Maintenance Window

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows [[-Data] <Object>] [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1TasksConfigurationFlexibleMaintenanceWindows

## DESCRIPTION

The Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows cmdlet invokes the POST method of the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows endpoint (Create Rule Maintenance Window)

Create a rule-level maintenance window owned by the given scope.
Created when the rule wizard opens; the window is referenced by id from the policy on save.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows -WhatIf
```

Shows the POST request to the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows endpoint without sending it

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
    Properties: active, end, frequency, interval, rules, startsOn, timezone
- filter (object) - Filter
    Properties: accountIds, groupIds, siteIds, taskType, tenant
- kind (string) - Window kind discriminator; only 'rule' can be created through this API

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

Endpoint : POST /web/api/v2.1/tasks-configuration/flexible/maintenance-windows
Required permissions : Upgrade Policy.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RuleMaintenanceWindows/Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows.html)

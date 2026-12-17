---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Reports
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Reports/Set-SentinelOneReportsDeleteTasks.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneReportsDeleteTasks
---

# Set-SentinelOneReportsDeleteTasks

## SYNOPSIS

Delete Default Report Tasks

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneReportsDeleteTasks [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1ReportsDeleteTasks

## DESCRIPTION

The Set-SentinelOneReportsDeleteTasks cmdlet invokes the POST method of the /web/api/v2.1/reports/delete-tasks endpoint (Delete Default Report Tasks)

You can schedule a default report to be generated on a routine.
Default Reports require Reports permission and appropriate license.
Use this command to remove a task to generate a report in the future.
To get an ID to delete a specific task, see Get Default Report Tasks.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneReportsDeleteTasks -WhatIf
```

Shows the POST request to the /web/api/v2.1/reports/delete-tasks endpoint without sending it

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
- filter (object) - Filter
    Properties: accountIds, createdAt__gte, createdAt__lte, frequency, groupIds, id, ids, interval, isTrend, name, query, scheduleType, scope, siteIds, sites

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

Endpoint : POST /web/api/v2.1/reports/delete-tasks
Required permissions : Reports Page.delete


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Reports/Set-SentinelOneReportsDeleteTasks.html)

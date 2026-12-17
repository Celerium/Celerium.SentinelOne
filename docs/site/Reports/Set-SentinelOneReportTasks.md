---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Reports
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Reports/Set-SentinelOneReportTasks.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneReportTasks
---

# Set-SentinelOneReportTasks

## SYNOPSIS

Create Default Report Task

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneReportTasks [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1ReportTasks

## DESCRIPTION

The Set-SentinelOneReportTasks cmdlet invokes the POST method of the /web/api/v2.1/report-tasks endpoint (Create Default Report Task)

Create a task to generate a default report immediately, one time in the future, or on a schedule.
Default Reports require Reports permission and appropriate license.
Best Practice: Get Default Report Tasks first, to have a basis for a new task.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneReportTasks -WhatIf
```

Shows the POST request to the /web/api/v2.1/report-tasks endpoint without sending it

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
    Properties: attachmentTypes, day, frequency, fromDate, insightTypes, isTrend, name, recipients, scheduleType, toDate
- filter (object) - Filter
    Properties: accountIds, scope, siteIds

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

Endpoint : POST /web/api/v2.1/report-tasks
Required permissions : Reports Page.create


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Reports/Set-SentinelOneReportTasks.html)

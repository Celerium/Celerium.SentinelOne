---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Activities
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Activities/Get-SentinelOneActivitiesTypes.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneActivitiesTypes
---

# Get-SentinelOneActivitiesTypes

## SYNOPSIS

Get Activity Types

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneActivitiesTypes [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ActivitiesTypes

## DESCRIPTION

The Get-SentinelOneActivitiesTypes cmdlet invokes the GET method of the /web/api/v2.1/activities/types endpoint (Get Activity Types)

Get a list of activity types.
This is useful to see valid values to filter activities in other commands.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneActivitiesTypes
```

Returns the result of the /web/api/v2.1/activities/types endpoint

## PARAMETERS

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/activities/types
Required permissions : Activity Page.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Activities/Get-SentinelOneActivitiesTypes.html)

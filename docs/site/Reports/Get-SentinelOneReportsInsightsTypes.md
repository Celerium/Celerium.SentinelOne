---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Reports
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Reports/Get-SentinelOneReportsInsightsTypes.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneReportsInsightsTypes
---

# Get-SentinelOneReportsInsightsTypes

## SYNOPSIS

Get Default Insight Reports

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneReportsInsightsTypes [[-SiteIds] <string[]>] [[-AccountIds] <string[]>]
 [[-GroupIds] <string[]>] [[-ForceUpdate] <bool>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ReportsInsightsTypes

## DESCRIPTION

The Get-SentinelOneReportsInsightsTypes cmdlet invokes the GET method of the /web/api/v2.1/reports/insights/types endpoint (Get Default Insight Reports)

Get the Insight Report types for Default Reports.
Default Reports require Reports permission and appropriate license.
These reports show high-level and detailed information on the state of your endpoint security.
Reports include statistics, trends, and summaries with easy to read and actionable information about your network.
Use this command to see the predefined reports.
This command does not give data for specific reports.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneReportsInsightsTypes
```

Returns the result of the /web/api/v2.1/reports/insights/types endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneReportsInsightsTypes -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/reports/insights/types endpoint limited to the defined SiteIds scope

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

### -ForceUpdate

Force update

Default value: False

```yaml
Type: System.Boolean
DefaultValue: False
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
  Position: 2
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
  Position: 0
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

Endpoint : GET /web/api/v2.1/reports/insights/types
Required permissions : Reports Page.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Reports/Get-SentinelOneReportsInsightsTypes.html)

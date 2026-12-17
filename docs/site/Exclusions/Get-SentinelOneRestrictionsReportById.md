---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Exclusions
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Get-SentinelOneRestrictionsReportById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRestrictionsReportById
---

# Get-SentinelOneRestrictionsReportById

## SYNOPSIS

Get Blocklist Import Validation Report

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRestrictionsReportById [-ReportId] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RestrictionsReportById

## DESCRIPTION

The Get-SentinelOneRestrictionsReportById cmdlet invokes the GET method of the /web/api/v2.1/restrictions/report/{report_id} endpoint (Get Blocklist Import Validation Report)

Get the Validation Report generated for the import to help you fix entries that did not import successfully

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRestrictionsReportById -ReportId '1234567890'
```

Returns the result of the /web/api/v2.1/restrictions/report/{report_id} endpoint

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

### -ReportId

The ID of the requested Validation Report.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- report_id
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

Endpoint : GET /web/api/v2.1/restrictions/report/{report_id}
Required permissions : Exclusions.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Get-SentinelOneRestrictionsReportById.html)

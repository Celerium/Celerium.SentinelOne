---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Threats
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreatsMitigationReportById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneThreatsMitigationReportById
---

# Get-SentinelOneThreatsMitigationReportById

## SYNOPSIS

Export Mitigation Report

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneThreatsMitigationReportById [-ReportId] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ThreatsMitigationReportById

## DESCRIPTION

The Get-SentinelOneThreatsMitigationReportById cmdlet invokes the GET method of the /web/api/v2.1/threats/mitigation-report/{report_id} endpoint (Export Mitigation Report)

Export the mitigation report as a CSV file.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneThreatsMitigationReportById -ReportId '1234567890'
```

Returns the result of the /web/api/v2.1/threats/mitigation-report/{report_id} endpoint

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

Mitigation report ID.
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

Endpoint : GET /web/api/v2.1/threats/mitigation-report/{report_id}
Required permissions : Activity Page.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreatsMitigationReportById.html)

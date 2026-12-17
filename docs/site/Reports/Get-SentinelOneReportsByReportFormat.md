---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Reports
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Reports/Get-SentinelOneReportsByReportFormat.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneReportsByReportFormat
---

# Get-SentinelOneReportsByReportFormat

## SYNOPSIS

Download Default Report

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneReportsByReportFormat [-ReportId] <string> [-ReportFormat] <string> [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ReportsByReportFormat

## DESCRIPTION

The Get-SentinelOneReportsByReportFormat cmdlet invokes the GET method of the /web/api/v2.1/reports/{report_id}/{report_format} endpoint (Download Default Report)

When the Management generates a default report, it is uploaded to the Management Console.
Default Reports require Reports permission and appropriate license.
Use this command to get the report as a PDF or HTML file.
To get the ID of the report, see Get Default Reports.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneReportsByReportFormat -ReportId '1234567890' -ReportFormat 'pdf'
```

Returns the result of the /web/api/v2.1/reports/{report_id}/{report_format} endpoint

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

### -ReportFormat

Report format.
Example: "pdf".

Allowed values:
'pdf', 'html'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- report_format
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ReportId

Report ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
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

Endpoint : GET /web/api/v2.1/reports/{report_id}/{report_format}
Required permissions : Reports Page.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Reports/Get-SentinelOneReportsByReportFormat.html)

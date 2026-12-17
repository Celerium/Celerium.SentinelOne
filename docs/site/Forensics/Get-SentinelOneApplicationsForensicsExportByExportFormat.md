---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Forensics
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Forensics/Get-SentinelOneApplicationsForensicsExportByExportFormat.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneApplicationsForensicsExportByExportFormat
---

# Get-SentinelOneApplicationsForensicsExportByExportFormat

## SYNOPSIS

Export Application

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneApplicationsForensicsExportByExportFormat [-ApplicationId] <string>
 [-ExportFormat] <string> [-SiteIds <string[]>] [-AccountIds <string[]>] [-GroupIds <string[]>]
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ApplicationsForensicsExportByExportFormat

## DESCRIPTION

The Get-SentinelOneApplicationsForensicsExportByExportFormat cmdlet invokes the GET method of the /web/api/v2.1/applications/{application_id}/forensics/export/{export_format} endpoint (Export Application)

[DEPRECATED] Returns an empty array

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneApplicationsForensicsExportByExportFormat -ApplicationId '1234567890' -ExportFormat 'csv'
```

Returns the result of the /web/api/v2.1/applications/{application_id}/forensics/export/{export_format} endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneApplicationsForensicsExportByExportFormat -ApplicationId '1234567890' -ExportFormat 'csv' -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/applications/{application_id}/forensics/export/{export_format} endpoint limited to the defined SiteIds scope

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
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ApplicationId

Application ID.
Example: "56ee72a79c7e5c62dd36e6b1".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- application_id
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

### -ExportFormat

Export format.
Example: "csv".

Allowed values:
'csv', 'json'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- export_format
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
  Position: Named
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/applications/{application_id}/forensics/export/{export_format}
Required permissions : Threats.view, Applications Page.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Forensics/Get-SentinelOneApplicationsForensicsExportByExportFormat.html)

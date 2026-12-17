---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: _Unique
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/_Unique/Get-SentinelOneNacConfigNacCsvExportSample.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: Special
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneNacConfigNacCsvExportSample
---

# Get-SentinelOneNacConfigNacCsvExportSample

## SYNOPSIS

Download sample CSV file

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneNacConfigNacCsvExportSample [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1NacConfigNacCsvExportSample

## DESCRIPTION

The Get-SentinelOneNacConfigNacCsvExportSample cmdlet invokes the GET method of the /web/api/v2.1/nac/config/api/v1/nac/csv/export/sample endpoint (Download sample CSV file)

Returns a presigned URL to download a sample NAC rules CSV file for reference

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneNacConfigNacCsvExportSample
```

Returns the result of the /web/api/v2.1/nac/config/api/v1/nac/csv/export/sample endpoint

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

Endpoint : GET /web/api/v2.1/nac/config/api/v1/nac/csv/export/sample
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Get-SentinelOneNacConfigNacCsvExportSample.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: _Unique
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/_Unique/Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: Special
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId
---

# Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId

## SYNOPSIS

Get CSV export status

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId [-FileOperationId] <string>
 [-ScopeType <string>] [-ScopeId <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1NacConfigNacCsvExportStatusByFileOperationId

## DESCRIPTION

The Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId cmdlet invokes the GET method of the /web/api/v2.1/nac/config/api/v1/nac/csv/export/status/{fileOperationId} endpoint (Get CSV export status)

Retrieves the current status of a CSV export request

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId -FileOperationId '1234567890'
```

Returns the result of the /web/api/v2.1/nac/config/api/v1/nac/csv/export/status/{fileOperationId} endpoint

## PARAMETERS

### -FileOperationId

Defines the fileOperationId value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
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

### -ScopeId

Scope ID

```yaml
Type: System.String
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

### -ScopeType

Scope Type

```yaml
Type: System.String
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

Endpoint : GET /web/api/v2.1/nac/config/api/v1/nac/csv/export/status/{fileOperationId}
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId.html)

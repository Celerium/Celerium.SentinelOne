---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: _Unique
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/_Unique/Set-SentinelOneNacConfigNacCsvUploadUrl.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: Special
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneNacConfigNacCsvUploadUrl
---

# Set-SentinelOneNacConfigNacCsvUploadUrl

## SYNOPSIS

Create presigned CSV upload URL

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneNacConfigNacCsvUploadUrl [-Data] <Object> [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1NacConfigNacCsvUploadUrl

## DESCRIPTION

The Set-SentinelOneNacConfigNacCsvUploadUrl cmdlet invokes the POST method of the /web/api/v2.1/nac/config/api/v1/nac/csv/upload-url endpoint (Create presigned CSV upload URL)

Generates a presigned URL for uploading a CSV file containing NAC rules

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneNacConfigNacCsvUploadUrl -Data @{ data = @{} } -WhatIf
```

Shows the POST request to the /web/api/v2.1/nac/config/api/v1/nac/csv/upload-url endpoint without sending it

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
- fileName (string) - File name
- fileSizeInBytes (integer) - File size in bytes
- scope (object) - Scope selector as JSON
    Properties: scopeIds, scopeType

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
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

Endpoint : POST /web/api/v2.1/nac/config/api/v1/nac/csv/upload-url
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Set-SentinelOneNacConfigNacCsvUploadUrl.html)

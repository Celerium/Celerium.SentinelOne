---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DeepVisibility
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvFetchFile.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneDvFetchFile
---

# Get-SentinelOneDvFetchFile

## SYNOPSIS

Download source process file

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneDvFetchFile [-DownloadToken] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1DvFetchFile

## DESCRIPTION

The Get-SentinelOneDvFetchFile cmdlet invokes the GET method of the /web/api/v2.1/dv/fetch-file endpoint (Download source process file)

Download the source process file associated with a Deep Visibility event.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneDvFetchFile -DownloadToken 'Example'
```

Returns the result of the /web/api/v2.1/dv/fetch-file endpoint

## PARAMETERS

### -DownloadToken

Download token

```yaml
Type: System.String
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/dv/fetch-file
Required permissions : Deep Visibility.fileFetch


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvFetchFile.html)

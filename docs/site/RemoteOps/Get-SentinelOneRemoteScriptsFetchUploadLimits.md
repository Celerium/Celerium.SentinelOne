---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RemoteOps
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteScriptsFetchUploadLimits.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRemoteScriptsFetchUploadLimits
---

# Get-SentinelOneRemoteScriptsFetchUploadLimits

## SYNOPSIS

Get upload limit for Package

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRemoteScriptsFetchUploadLimits [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RemoteScriptsFetchUploadLimits

## DESCRIPTION

The Get-SentinelOneRemoteScriptsFetchUploadLimits cmdlet invokes the GET method of the /web/api/v2.1/remote-scripts/fetch-upload-limits endpoint (Get upload limit for Package)

Get upload limit for Package

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRemoteScriptsFetchUploadLimits
```

Returns the result of the /web/api/v2.1/remote-scripts/fetch-upload-limits endpoint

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

Endpoint : GET /web/api/v2.1/remote-scripts/fetch-upload-limits
Required permissions : Remote Script Orchestration.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteScriptsFetchUploadLimits.html)

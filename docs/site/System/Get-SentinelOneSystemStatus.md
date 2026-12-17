---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: System
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemStatus.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSystemStatus
---

# Get-SentinelOneSystemStatus

## SYNOPSIS

System Status

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSystemStatus [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SystemStatus

## DESCRIPTION

The Get-SentinelOneSystemStatus cmdlet invokes the GET method of the /web/api/v2.1/system/status endpoint (System Status)

Get an indication of the system's health status.
This command always returns a positive response when the Management Console and API server are up and running.
In these cases, some features or capabilities might be impaired.
This command does not require authentication.
Rate limit: 1 call per second for each IP address that communicates with the Console.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSystemStatus
```

Returns the result of the /web/api/v2.1/system/status endpoint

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

Endpoint : GET /web/api/v2.1/system/status
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemStatus.html)

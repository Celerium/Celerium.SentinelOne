---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: System
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemStatusCache.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSystemStatusCache
---

# Get-SentinelOneSystemStatusCache

## SYNOPSIS

Cache Status

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSystemStatusCache [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SystemStatusCache

## DESCRIPTION

The Get-SentinelOneSystemStatusCache cmdlet invokes the GET method of the /web/api/v2.1/system/status/cache endpoint (Cache Status)

[DEPRECATED] Works the same way as "System Status" endpoint.
This command does not require authentication.
Rate limit: 1 call per second for each IP address that communicates with the Console.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSystemStatusCache
```

Returns the result of the /web/api/v2.1/system/status/cache endpoint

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

Endpoint : GET /web/api/v2.1/system/status/cache
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemStatusCache.html)

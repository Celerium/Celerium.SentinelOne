---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DeepVisibility
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvQueryStatus.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneDvQueryStatus
---

# Get-SentinelOneDvQueryStatus

## SYNOPSIS

[DEPRECATED] Get Query Status

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneDvQueryStatus [-QueryId] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1DvQueryStatus

## DESCRIPTION

The Get-SentinelOneDvQueryStatus cmdlet invokes the GET method of the /web/api/v2.1/dv/query-status endpoint ([DEPRECATED] Get Query Status)

Get that status of a Deep Visibility Query.
When the status is FINISHED, you can get the results with the queryId in "Get Events".
Deep Visibility requires Complete SKU.
Rate limit: 1 call per second for each different user token.
responseState can return these values: EMPTY_RESULTS, EVENTS_RUNNING, FAILED, FAILED_CLIENT, FINISHED, PLANNING, PROCESS_RUNNING, QUERY_CANCEL, QUERY_EXPIRED, QUERY_NOT_FOUND, QUERY_RUNNING, RUNNING, TIMED_OUT.

This endpoint is deprecated by SentinelOne and may be removed in a future API version

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneDvQueryStatus -QueryId '1234567890'
```

Returns the result of the /web/api/v2.1/dv/query-status endpoint

## PARAMETERS

### -QueryId

QueryId obtained when creating a query under Create Query.
Example: "q1xx2xx3".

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

Endpoint : GET /web/api/v2.1/dv/query-status
Required permissions : SDL Data.viewEdr


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvQueryStatus.html)

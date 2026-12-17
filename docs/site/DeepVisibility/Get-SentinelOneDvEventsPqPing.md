---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DeepVisibility
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvEventsPqPing.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneDvEventsPqPing
---

# Get-SentinelOneDvEventsPqPing

## SYNOPSIS

[DEPRECATED] Ping a Power Query if results haven't been retrieved

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneDvEventsPqPing [[-QueryId] <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1DvEventsPqPing

## DESCRIPTION

The Get-SentinelOneDvEventsPqPing cmdlet invokes the GET method of the /web/api/v2.1/dv/events/pq-ping endpoint ([DEPRECATED] Ping a Power Query if results haven't been retrieved)

Ping a Deep Visibility Power Query using the queryId if results have not returned from an initial Power Query or a previous ping.
Use pq-ping soon after initiating a Power Query via the /web/api/v2.1/dv/events/pq endpoint.
It is recommended to create a script that initiates the Power Query and then pings the query every few seconds to check the status and retrieve results when they are ready.
If the ping is run after a significant delay, it may result in a 503 Service Unavailable response.
This indicates that the results are no longer available due to cache eviction.

This endpoint is deprecated by SentinelOne and may be removed in a future API version

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneDvEventsPqPing
```

Returns the result of the /web/api/v2.1/dv/events/pq-ping endpoint

## PARAMETERS

### -QueryId

QueryId query param

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/dv/events/pq-ping
Required permissions : SDL Data.viewEdr


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvEventsPqPing.html)

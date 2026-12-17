---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: LongRunningQuery
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/LongRunningQuery/Get-SentinelOneSdlQueriesById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSdlQueriesById
---

# Get-SentinelOneSdlQueriesById

## SYNOPSIS

Poll query

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSdlQueriesById [-Id] <string> -XDatasetQueryForwardTag <string> -LastStepSeen <long>
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SdlQueriesById

## DESCRIPTION

The Get-SentinelOneSdlQueriesById cmdlet invokes the GET method of the /sdl/v2/api/queries/{id} endpoint (Poll query)

Poll a previously launched query by its unique identifier.
Responses will return a 'QueryResult'.
If the query has not yet completed, the 'data' field will be null.
Once the query completes, 'data' will contain the full result set (up to configured limits).
It is recommended to poll every second; queries expire after the configured TTL (default 30 seconds).
The 'X-Dataset-Query-Forward-Tag' header value from the launch query response must be applied for routing.
Authorization is accomplished via a Bearer service token in the request header.
Service tokens are not tied to a specific user.
Learn more about service users here: https://community.sentinelone.com/s/article/000005290.
Due to limitations, clicking "Run on console" may not work as expected

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSdlQueriesById -Id '1234567890' -XDatasetQueryForwardTag 'Example' -LastStepSeen 10
```

Returns the result of the /sdl/v2/api/queries/{id} endpoint

## PARAMETERS

### -Id

The unique query identifier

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
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LastStepSeen

The step to start return result from

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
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

### -XDatasetQueryForwardTag

routing header

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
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

Endpoint : GET /sdl/v2/api/queries/{id}
Required permissions : Skylight Query API.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/LongRunningQuery/Get-SentinelOneSdlQueriesById.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DeepVisibility
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvProcessState.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneDvProcessState
---

# Get-SentinelOneDvProcessState

## SYNOPSIS

[DEPRECATED] Get Process State

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneDvProcessState [-QueryId] <string> [[-Skip] <long>] [[-Limit] <long>]
 [[-Cursor] <string>] [[-SortBy] <string>] [[-SortOrder] <string>] [-AllResults] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1DvProcessState

## DESCRIPTION

The Get-SentinelOneDvProcessState cmdlet invokes the GET method of the /web/api/v2.1/dv/process-state endpoint ([DEPRECATED] Get Process State)

Get details of all Deep Visibility processes from a queryId.To get the ID from "init-query".
See "Create Query and get QueryId".

This endpoint is deprecated by SentinelOne and may be removed in a future API version

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneDvProcessState -QueryId '1234567890'
```

Returns the result of the /web/api/v2.1/dv/process-state endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneDvProcessState -QueryId '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/dv/process-state endpoint limited to the defined number of items

### EXAMPLE 3

```powershell
Get-SentinelOneDvProcessState -QueryId '1234567890' -AllResults
```

Returns every item from the /web/api/v2.1/dv/process-state endpoint by following the pagination cursor

## PARAMETERS

### -AllResults

Returns all items from the endpoint by following the pagination cursor

When using this parameter there is no need to use the cursor parameter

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

### -Cursor

Cursor position returned by the last request.
Use to iterate over more than 1000 items.
Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Limit

Limit number of returned items (1-1000).
Example: "10".

Default value: 10

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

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

### -Skip

Skip first number of items (0-1000).
To iterate over more than 1000 items, use "cursor".
Example: "150".

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SortBy

Events sorted by field.
Example: "SrcProcStartTime".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SortOrder

Event sorting order.
Example: "asc".

Allowed values:
'asc', 'desc'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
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

Endpoint : GET /web/api/v2.1/dv/process-state
Required permissions : SDL Data.viewEdr


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvProcessState.html)

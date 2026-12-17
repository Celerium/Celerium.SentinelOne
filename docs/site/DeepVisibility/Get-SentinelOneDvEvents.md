---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DeepVisibility
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvEvents.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneDvEvents
---

# Get-SentinelOneDvEvents

## SYNOPSIS

[DEPRECATED] Get Events / [DEPRECATED] Get Events By Type

## SYNTAX

### List (Default)

```
Get-SentinelOneDvEvents -QueryId <string> [-Skip <long>] [-Limit <long>] [-Cursor <string>]
 [-SubQuery <string>] [-SortBy <string>] [-SortOrder <string>] [-AllResults] [-Raw]
 [<CommonParameters>]
```

### ById

```
Get-SentinelOneDvEvents [-EventType] <string> -QueryId <string> [-Skip <long>] [-Limit <long>]
 [-Cursor <string>] [-SubQuery <string>] [-SortBy <string>] [-SortOrder <string>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1DvEvents
  - Get-S1DvEventsByEventType
  - Get-SentinelOneDvEventsByEventType

## DESCRIPTION

Parameter set [ List ] - The Get-SentinelOneDvEvents cmdlet invokes the GET method of the /web/api/v2.1/dv/events endpoint ([DEPRECATED] Get Events)

Get all Deep Visibility events from a queryId.
You can use this command to send a sub-query, a new query to run on these events.
Get the ID from "init-query".
See "Create Query and get QueryId".
For complete documentation, see Query Syntax in the Knowledge Base (support.sentinelone.com) or the Console Help.

This endpoint is deprecated by SentinelOne and may be removed in a future API version

Parameter set [ ById ] - The Get-SentinelOneDvEvents cmdlet invokes the GET method of the /web/api/v2.1/dv/events/{event_type} endpoint ([DEPRECATED] Get Events By Type)

Get Deep Visibility results from the query that matches the given event type.
Valid event_type values below shown as "event_type - (objectTypes)":
process - (Process Exit, Process Modification, Process Creation, Duplicate Process Handle, Duplicate Thread Handle, Open Remote Process Handle, Remote Thread Creation, Remote Process Termination, Command Script)
ip - (IP Connect, IP Listen)
file - (File Modification, File Creation, File Scan, File Deletion, File Rename, Pre Execution Detection)
logins - (Login, Logout)
url - (GET, OPTIONS, POST, PUT, DELETE, CONNECT, HEAD)
dns - (DNS Resolved, DNS Unresolved)
scheduled_task - (Task Register, Task Update, Task Start, Task Trigger, Task Delete)
registry - (Registry Key Create, Registry Key Rename, Registry Key Delete, Registry Key Export, Registry Key Security Changed, Registry Key Import, Registry Value Modified, Registry Value Create, Registry Value Delete)
indicators - (Behavioral Indicators)
module - (Module Load)

This endpoint is deprecated by SentinelOne and may be removed in a future API version

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneDvEvents -QueryId '1234567890'
```

Returns the result of the /web/api/v2.1/dv/events endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneDvEvents -QueryId '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/dv/events endpoint limited to the defined number of items

### EXAMPLE 3

```powershell
Get-SentinelOneDvEvents -QueryId '1234567890' -AllResults
```

Returns every item from the /web/api/v2.1/dv/events endpoint by following the pagination cursor

### EXAMPLE 4

```powershell
Get-SentinelOneDvEvents -EventType 'Example' -QueryId '1234567890'
```

Returns the result of the /web/api/v2.1/dv/events/{event_type} endpoint

### EXAMPLE 5

```powershell
Get-SentinelOneDvEvents -EventType 'Example' -QueryId '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/dv/events/{event_type} endpoint limited to the defined number of items

### EXAMPLE 6

```powershell
Get-SentinelOneDvEvents -EventType 'Example' -QueryId '1234567890' -AllResults
```

Returns every item from the /web/api/v2.1/dv/events/{event_type} endpoint by following the pagination cursor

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
- Name: List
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
Should be used instead of skip.
cursor currently supports sort by with createdAt, pid, processStartTime

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EventType

Event type for Autocomplete

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- event_type
ParameterSets:
- Name: ById
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
  Position: Named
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
- Name: ById
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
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
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
  Position: Named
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
Example: "createdAt".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
  Position: Named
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
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SubQuery

Create a sub query to run on the data that was already pulled

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
- Name: List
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

Endpoint : GET /web/api/v2.1/dv/events
Endpoint : GET /web/api/v2.1/dv/events/{event_type}
Required permissions : SDL Data.viewEdr


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvEvents.html)

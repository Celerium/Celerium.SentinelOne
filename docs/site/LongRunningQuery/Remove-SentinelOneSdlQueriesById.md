---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: LongRunningQuery
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/LongRunningQuery/Remove-SentinelOneSdlQueriesById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneSdlQueriesById
---

# Remove-SentinelOneSdlQueriesById

## SYNOPSIS

Delete query

## SYNTAX

### __AllParameterSets

```
Remove-SentinelOneSdlQueriesById [-Id] <string> -XDatasetQueryForwardTag <string> [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1SdlQueriesById

## DESCRIPTION

The Remove-SentinelOneSdlQueriesById cmdlet invokes the DELETE method of the /sdl/v2/api/queries/{id} endpoint (Delete query)

Remove query from the list of launched queries.
Clients are required to call this after their query is complete.
Subsequent polls using specified token will return not found response.
The 'X-Dataset-Query-Forward-Tag' header value from the launch query response must be applied for routing.
Authorization is accomplished via a Bearer service token in the request header.
Service tokens are not tied to a specific user.
Learn more about service users here: https://community.sentinelone.com/s/article/000005290.
Due to limitations, clicking "Run on console" may not work as expected

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneSdlQueriesById -Id '1234567890' -XDatasetQueryForwardTag 'Example' -WhatIf
```

Shows the DELETE request to the /sdl/v2/api/queries/{id} endpoint without sending it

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

Endpoint : DELETE /sdl/v2/api/queries/{id}
Required permissions : Skylight Query API.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/LongRunningQuery/Remove-SentinelOneSdlQueriesById.html)

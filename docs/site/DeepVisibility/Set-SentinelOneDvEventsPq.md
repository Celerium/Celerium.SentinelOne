---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DeepVisibility
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Set-SentinelOneDvEventsPq.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneDvEventsPq
---

# Set-SentinelOneDvEventsPq

## SYNOPSIS

[DEPRECATED] Create a Power Query and Get QueryId

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneDvEventsPq [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1DvEventsPq

## DESCRIPTION

The Set-SentinelOneDvEventsPq cmdlet invokes the POST method of the /web/api/v2.1/dv/events/pq endpoint ([DEPRECATED] Create a Power Query and Get QueryId)

Start a Deep Visibility Power Query, get back status and potential results (ping afterwards using the queryId if query has not finished)

This endpoint is deprecated by SentinelOne and may be removed in a future API version

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneDvEventsPq -WhatIf
```

Shows the POST request to the /web/api/v2.1/dv/events/pq endpoint without sending it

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

### -Data

Defines the request body.
Accepts a hashtable, an object, or a JSON string

Body properties:
- accountIds (array) - List of Account IDs to filter by
- fromDate (string) - Events created after this timestamp
- limit (integer) - Limit number of returned items (1-100000)
- query (string) - Events matching the query search term will be returned
- siteIds (array) - List of Site IDs to filter by
- toDate (string) - Events created before or at this timestamp

```yaml
Type: System.Object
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : POST /web/api/v2.1/dv/events/pq
Required permissions : SDL Data.viewEdr


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Set-SentinelOneDvEventsPq.html)

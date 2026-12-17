---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: GraphQuery
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById
---

# Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById

## SYNOPSIS

Delete graph query

## SYNTAX

### __AllParameterSets

```
Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById [-QueryId] <string>
 [-AccountIds <string[]>] [-SiteIds <string[]>] [-GroupIds <string[]>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1XdrGraphExplorerQueryManagementQueryById

## DESCRIPTION

The Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById cmdlet invokes the DELETE method of the /web/api/v2.1/xdr/graph-explorer/query/management/query/{query_id} endpoint (Delete graph query)

Delete graph query

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById -QueryId '1234567890' -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/xdr/graph-explorer/query/management/query/{query_id} endpoint without sending it

## PARAMETERS

### -AccountIds

List of Account IDs to filter by

```yaml
Type: System.String[]
DefaultValue: ''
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

### -GroupIds

List of Group IDs to filter by

```yaml
Type: System.String[]
DefaultValue: ''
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

### -QueryId

Query ID

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- query_id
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

### -SiteIds

List of Site IDs to filter by

```yaml
Type: System.String[]
DefaultValue: ''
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : DELETE /web/api/v2.1/xdr/graph-explorer/query/management/query/{query_id}
Required permissions : XDR Inventory.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Remove-SentinelOneXdrGraphExplorerQueryManagementQueryById.html)

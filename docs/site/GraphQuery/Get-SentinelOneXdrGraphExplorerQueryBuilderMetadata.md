---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: GraphQuery
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrGraphExplorerQueryBuilderMetadata.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneXdrGraphExplorerQueryBuilderMetadata
---

# Get-SentinelOneXdrGraphExplorerQueryBuilderMetadata

## SYNOPSIS

Get Graph Query Builder Initial Metadata

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneXdrGraphExplorerQueryBuilderMetadata [[-AccountIds] <string[]>]
 [[-SiteIds] <string[]>] [[-GroupIds] <string[]>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1XdrGraphExplorerQueryBuilderMetadata

## DESCRIPTION

The Get-SentinelOneXdrGraphExplorerQueryBuilderMetadata cmdlet invokes the GET method of the /web/api/v2.1/xdr/graph-explorer/query/builder/metadata endpoint (Get Graph Query Builder Initial Metadata)

Get graph query builder initial metadata

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneXdrGraphExplorerQueryBuilderMetadata
```

Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/builder/metadata endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneXdrGraphExplorerQueryBuilderMetadata -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/builder/metadata endpoint limited to the defined AccountIds scope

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
  Position: 0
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
  Position: 2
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

### -SiteIds

List of Site IDs to filter by

```yaml
Type: System.String[]
DefaultValue: ''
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/xdr/graph-explorer/query/builder/metadata
Required permissions : XDR Inventory.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrGraphExplorerQueryBuilderMetadata.html)

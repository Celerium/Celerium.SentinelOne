---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: GraphQuery
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrGraphExplorerQueryBuilderAutocomplete.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneXdrGraphExplorerQueryBuilderAutocomplete
---

# Get-SentinelOneXdrGraphExplorerQueryBuilderAutocomplete

## SYNOPSIS

Auto Complete

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneXdrGraphExplorerQueryBuilderAutocomplete [-Key] <string> [[-Ids] <string[]>]
 [[-GroupIds] <string[]>] [[-AccountIds] <string[]>] [[-Text] <string>] [[-Version] <string>]
 [[-Limit] <long>] [[-SubCategoriesIds] <string[]>] [[-CategoryIds] <string[]>]
 [[-SiteIds] <string[]>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1XdrGraphExplorerQueryBuilderAutocomplete

## DESCRIPTION

The Get-SentinelOneXdrGraphExplorerQueryBuilderAutocomplete cmdlet invokes the GET method of the /web/api/v2.1/xdr/graph-explorer/query/builder/autocomplete endpoint (Auto Complete)

This api is now deprecated use /xdr/graph-explorer/query/builder/autocomplete/v2 instead.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneXdrGraphExplorerQueryBuilderAutocomplete -Key 'Example'
```

Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/builder/autocomplete endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneXdrGraphExplorerQueryBuilderAutocomplete -Key 'Example' -AccountIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/xdr/graph-explorer/query/builder/autocomplete endpoint limited to the defined AccountIds scope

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
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CategoryIds

List of category ids

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 8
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

### -Ids

List of asset type ids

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

### -Key

Search field key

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

### -Limit

Limit number of returned items

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 6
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
  Position: 9
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SubCategoriesIds

List of subCategory ids

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 7
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Text

Search term text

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

### -Version

Version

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

Endpoint : GET /web/api/v2.1/xdr/graph-explorer/query/builder/autocomplete
Required permissions : XDR Inventory.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrGraphExplorerQueryBuilderAutocomplete.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Inventory
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsSubCategories.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneXdrAssetsSubCategories
---

# Get-SentinelOneXdrAssetsSubCategories

## SYNOPSIS

Counts per subcategory for categories

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneXdrAssetsSubCategories [[-AccountIds] <string[]>] [[-SiteIds] <string[]>]
 [[-GroupIds] <string[]>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1XdrAssetsSubCategories

## DESCRIPTION

The Get-SentinelOneXdrAssetsSubCategories cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/sub-categories endpoint (Counts per subcategory for categories)

Get asset counts per subcategory for each category

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneXdrAssetsSubCategories
```

Returns the result of the /web/api/v2.1/xdr/assets/sub-categories endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneXdrAssetsSubCategories -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/xdr/assets/sub-categories endpoint limited to the defined AccountIds scope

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

Endpoint : GET /web/api/v2.1/xdr/assets/sub-categories
Required permissions : XDR Inventory.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsSubCategories.html)

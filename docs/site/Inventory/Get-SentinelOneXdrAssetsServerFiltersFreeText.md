---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Inventory
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsServerFiltersFreeText.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneXdrAssetsServerFiltersFreeText
---

# Get-SentinelOneXdrAssetsServerFiltersFreeText

## SYNOPSIS

Free text filters

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneXdrAssetsServerFiltersFreeText [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1XdrAssetsServerFiltersFreeText

## DESCRIPTION

The Get-SentinelOneXdrAssetsServerFiltersFreeText cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/server/filters/free-text endpoint (Free text filters)

Get free text filters

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneXdrAssetsServerFiltersFreeText
```

Returns the result of the /web/api/v2.1/xdr/assets/server/filters/free-text endpoint

## PARAMETERS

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

Endpoint : GET /web/api/v2.1/xdr/assets/server/filters/free-text
Required permissions : XDR Inventory.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsServerFiltersFreeText.html)

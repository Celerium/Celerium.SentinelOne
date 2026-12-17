---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: _Unique
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/_Unique/Get-SentinelOneNacConfigNacRulesMetadataColumns.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: Special
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneNacConfigNacRulesMetadataColumns
---

# Get-SentinelOneNacConfigNacRulesMetadataColumns

## SYNOPSIS

Get column metadata

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneNacConfigNacRulesMetadataColumns [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1NacConfigNacRulesMetadataColumns

## DESCRIPTION

The Get-SentinelOneNacConfigNacRulesMetadataColumns cmdlet invokes the GET method of the /web/api/v2.1/nac/config/api/v1/nac/rules/metadata/columns endpoint (Get column metadata)

Retrieves metadata about rule table columns

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneNacConfigNacRulesMetadataColumns
```

Returns the result of the /web/api/v2.1/nac/config/api/v1/nac/rules/metadata/columns endpoint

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

Endpoint : GET /web/api/v2.1/nac/config/api/v1/nac/rules/metadata/columns
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Get-SentinelOneNacConfigNacRulesMetadataColumns.html)

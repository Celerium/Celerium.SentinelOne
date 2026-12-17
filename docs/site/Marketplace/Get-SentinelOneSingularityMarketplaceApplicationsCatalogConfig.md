---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Marketplace
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig
---

# Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig

## SYNOPSIS

Get Configuration Fields

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig [-ApplicationCatalogId] <string>
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SingularityMarketplaceApplicationsCatalogConfig

## DESCRIPTION

The Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig cmdlet invokes the GET method of the /web/api/v2.1/singularity-marketplace/applications-catalog/{applicationCatalogId}/config endpoint (Get Configuration Fields)

Get the Configuration Fields of the Catalog Application.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig -ApplicationCatalogId '1234567890'
```

Returns the result of the /web/api/v2.1/singularity-marketplace/applications-catalog/{applicationCatalogId}/config endpoint

## PARAMETERS

### -ApplicationCatalogId

Defines the applicationCatalogId value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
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

Endpoint : GET /web/api/v2.1/singularity-marketplace/applications-catalog/{applicationCatalogId}/config
Required permissions : Singularity Marketplace.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Marketplace
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsConfig.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSingularityMarketplaceApplicationsConfig
---

# Get-SentinelOneSingularityMarketplaceApplicationsConfig

## SYNOPSIS

Get Configuration Fields For Installed Application

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSingularityMarketplaceApplicationsConfig [-ApplicationId] <string> [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SingularityMarketplaceApplicationsConfig

## DESCRIPTION

The Get-SentinelOneSingularityMarketplaceApplicationsConfig cmdlet invokes the GET method of the /web/api/v2.1/singularity-marketplace/applications/{applicationId}/config endpoint (Get Configuration Fields For Installed Application)

Get the Catalog Application Configuration Fields.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSingularityMarketplaceApplicationsConfig -ApplicationId '1234567890'
```

Returns the result of the /web/api/v2.1/singularity-marketplace/applications/{applicationId}/config endpoint

## PARAMETERS

### -ApplicationId

Defines the applicationId value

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

Endpoint : GET /web/api/v2.1/singularity-marketplace/applications/{applicationId}/config
Required permissions : Singularity Marketplace.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsConfig.html)

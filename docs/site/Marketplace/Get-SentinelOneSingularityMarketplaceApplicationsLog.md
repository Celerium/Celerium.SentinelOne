---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Marketplace
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsLog.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSingularityMarketplaceApplicationsLog
---

# Get-SentinelOneSingularityMarketplaceApplicationsLog

## SYNOPSIS

Get application log

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSingularityMarketplaceApplicationsLog [-Id] <string> [-OnlyErrors <string>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SingularityMarketplaceApplicationsLog

## DESCRIPTION

The Get-SentinelOneSingularityMarketplaceApplicationsLog cmdlet invokes the GET method of the /web/api/v2.1/singularity-marketplace/applications/{id}/log endpoint (Get application log)

Returns application invocation log.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSingularityMarketplaceApplicationsLog -Id '1234567890'
```

Returns the result of the /web/api/v2.1/singularity-marketplace/applications/{id}/log endpoint

## PARAMETERS

### -Id

Application ID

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

### -OnlyErrors

If true, only logs with error status ('Failure' or 'Retry') will be returned

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- only_errors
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

Endpoint : GET /web/api/v2.1/singularity-marketplace/applications/{id}/log
Required permissions : Singularity Marketplace.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsLog.html)

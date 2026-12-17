---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DetectionRules
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibraryDataSources.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneDetectionLibraryDataSources
---

# Get-SentinelOneDetectionLibraryDataSources

## SYNOPSIS

Get Data Sources

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneDetectionLibraryDataSources [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1DetectionLibraryDataSources

## DESCRIPTION

The Get-SentinelOneDetectionLibraryDataSources cmdlet invokes the GET method of the /web/api/v2.1/detection-library/data-sources endpoint (Get Data Sources)

Get Data Sources valid for Managed Detection Rules

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneDetectionLibraryDataSources
```

Returns the result of the /web/api/v2.1/detection-library/data-sources endpoint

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

Endpoint : GET /web/api/v2.1/detection-library/data-sources
Required permissions : Custom Rules.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibraryDataSources.html)

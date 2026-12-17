---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Hyperautomation
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport
---

# Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport

## SYNOPSIS

Batch export custom custom integrations

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport [-CustomIntegrationIds] <string>
 [[-GroupIds] <string>] [[-SiteIds] <string>] [[-AccountIds] <string>] [[-Cicdschema] <string>]
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1HyperAutomateCustomIntegrationImportExportExport

## DESCRIPTION

The Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export endpoint (Batch export custom custom integrations)

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport -CustomIntegrationIds '1234567890'
```

Returns the result of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport -CustomIntegrationIds '1234567890' -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export endpoint limited to the defined SiteIds scope

## PARAMETERS

### -AccountIds

Defines the accountIds value

```yaml
Type: System.String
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

### -Cicdschema

Defines the cicdschema value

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

### -CustomIntegrationIds

Defines the custom_integration_ids value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- custom_integration_ids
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

### -GroupIds

Defines the groupIds value

```yaml
Type: System.String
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

Defines the siteIds value

```yaml
Type: System.String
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export
Required permissions : Hyper Automate.customIntegrationsEdit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport.html)

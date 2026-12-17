---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Hyperautomation
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile
---

# Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile

## SYNOPSIS

Import custom integration from OpenAPI/Swagger spec file

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile [-Data] <Object>
 [[-Cicdschema] <string>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1HyperAutomateCustomIntegrationImportExportImportOpenapiFile

## DESCRIPTION

The Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile cmdlet invokes the POST method of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import/openapi/file endpoint (Import custom integration from OpenAPI/Swagger spec file)

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile -Data @{ data = @{} } -WhatIf
```

Shows the POST request to the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import/openapi/file endpoint without sending it

## PARAMETERS

### -Cicdschema

Defines the cicdschema value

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

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Data

Defines the request body.
Accepts a hashtable, an object, or a JSON string

Body properties:
- data (string)
- file (string)
- filter (string)

```yaml
Type: System.Object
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

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

Endpoint : POST /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import/openapi/file
Required permissions : Hyper Automate.customIntegrationsCreate


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Hyperautomation
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport
---

# Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport

## SYNOPSIS

Import custom integration

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport [-Data] <Object>
 [[-GroupIds] <string>] [[-SiteIds] <string>] [[-AccountIds] <string>] [[-Cicdschema] <string>]
 [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1HyperAutomateCustomIntegrationImportExportImport

## DESCRIPTION

The Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport cmdlet invokes the POST method of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import endpoint (Import custom integration)

Import a custom integration that has been previously exported.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport -Data @{ data = @{} } -WhatIf
```

Shows the POST request to the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import endpoint without sending it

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
- data (object)
    Properties: actions, auth_form_metadata, default_connection_data, description, logo, product_key, product_name, state, vendor_key, vendor_logo, vendor_name
- filter (object)
    Properties: type, value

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

Endpoint : POST /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import
Required permissions : Hyper Automate.customIntegrationsCreate


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport.html)

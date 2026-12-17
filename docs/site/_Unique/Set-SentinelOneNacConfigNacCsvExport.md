---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: _Unique
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/_Unique/Set-SentinelOneNacConfigNacCsvExport.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: Special
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneNacConfigNacCsvExport
---

# Set-SentinelOneNacConfigNacCsvExport

## SYNOPSIS

Export NAC rules to CSV

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneNacConfigNacCsvExport [-Data] <Object> [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1NacConfigNacCsvExport

## DESCRIPTION

The Set-SentinelOneNacConfigNacCsvExport cmdlet invokes the POST method of the /web/api/v2.1/nac/config/api/v1/nac/csv/export endpoint (Export NAC rules to CSV)

Triggers an async CSV export of NAC rules based on filters and sorting

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneNacConfigNacCsvExport -Data @{ data = @{} } -WhatIf
```

Shows the POST request to the /web/api/v2.1/nac/config/api/v1/nac/csv/export endpoint without sending it

## PARAMETERS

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
- filters (array) - Filters
- includeParents (boolean) - Include rules from parent scopes
- scopeSelector (object) - Scope selector as JSON
    Properties: scopeIds, scopeType
- sorts (array) - Sorting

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

Endpoint : POST /web/api/v2.1/nac/config/api/v1/nac/csv/export
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Set-SentinelOneNacConfigNacCsvExport.html)

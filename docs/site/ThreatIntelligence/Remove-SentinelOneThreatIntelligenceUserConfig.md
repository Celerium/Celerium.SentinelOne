---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ThreatIntelligence
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Remove-SentinelOneThreatIntelligenceUserConfig.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneThreatIntelligenceUserConfig
---

# Remove-SentinelOneThreatIntelligenceUserConfig

## SYNOPSIS

Delete Threat Intelligence user config

## SYNTAX

### __AllParameterSets

```
Remove-SentinelOneThreatIntelligenceUserConfig [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1ThreatIntelligenceUserConfig

## DESCRIPTION

The Remove-SentinelOneThreatIntelligenceUserConfig cmdlet invokes the DELETE method of the /web/api/v2.1/threat-intelligence/user-config endpoint (Delete Threat Intelligence user config)

Delete Threat Intelligence user config that match the filter.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneThreatIntelligenceUserConfig -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/threat-intelligence/user-config endpoint without sending it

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
- accountIds (array) - List of Account IDs to filter by
- siteIds (array) - List of Site IDs to filter by
- tenant (boolean) - Indicates a tenant scope request

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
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

Endpoint : DELETE /web/api/v2.1/threat-intelligence/user-config
Required permissions : Threat Intelligence.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Remove-SentinelOneThreatIntelligenceUserConfig.html)

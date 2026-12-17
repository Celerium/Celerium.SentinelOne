---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DetectionRules
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneDetectionLibraryPlatformRulesSettings.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneDetectionLibraryPlatformRulesSettings
---

# Set-SentinelOneDetectionLibraryPlatformRulesSettings

## SYNOPSIS

Update settings for Managed Detection Rules

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneDetectionLibraryPlatformRulesSettings [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1DetectionLibraryPlatformRulesSettings

## DESCRIPTION

The Set-SentinelOneDetectionLibraryPlatformRulesSettings cmdlet invokes the PUT method of the /web/api/v2.1/detection-library/platform-rules/settings endpoint (Update settings for Managed Detection Rules)

Update settings for Managed Detection Rules

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneDetectionLibraryPlatformRulesSettings -WhatIf
```

Shows the PUT request to the /web/api/v2.1/detection-library/platform-rules/settings endpoint without sending it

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
- autoDefault (string) - Set to On to enable all auto default Platform Detection Rules.
Set to Off to stop auto enabling all future Auto Default Platform Detection Rules.
- core (string) - Set to On to enable all Core Platform Detection Rules.
Set to Off to stop auto enabling all future Core Platform Detection Rules.
- disableInheritance (boolean) - Set to true to disable Platform Detection settings inheritance from the parent scope.
- emergingThreat (string) - Set to On to auto enable all future Emerging Threat Platform Detection Rules.
Set to Off to stop auto enabling all future Emerging Threat Platform Detection ...
- scopeId (string) - The Account or Site ID, depending on the scope.
Null if the scope is Global.
- scopeLevel (string) - Scope level.
- smartDefault (string) - Set to On to enable all smart default Platform Detection Rules.
Set to Off to stop auto enabling all future Smart Default Platform Detection Rules.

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

Endpoint : PUT /web/api/v2.1/detection-library/platform-rules/settings
Required permissions : Custom Rules.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneDetectionLibraryPlatformRulesSettings.html)

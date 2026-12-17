---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DetectionRules
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibraryPlatformRulesSettings.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneDetectionLibraryPlatformRulesSettings
---

# Get-SentinelOneDetectionLibraryPlatformRulesSettings

## SYNOPSIS

Get settings for Managed Detection Rules

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneDetectionLibraryPlatformRulesSettings [-ScopeLevel] <string> [[-ScopeId] <string>]
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1DetectionLibraryPlatformRulesSettings

## DESCRIPTION

The Get-SentinelOneDetectionLibraryPlatformRulesSettings cmdlet invokes the GET method of the /web/api/v2.1/detection-library/platform-rules/settings endpoint (Get settings for Managed Detection Rules)

Get settings for Managed Detection Rules for the given scope

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneDetectionLibraryPlatformRulesSettings -ScopeLevel 'site'
```

Returns the result of the /web/api/v2.1/detection-library/platform-rules/settings endpoint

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

### -ScopeId

The Account or Site ID, depending on the scope.
Null if the scope is Global.
Example: "225494730938493804".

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

### -ScopeLevel

Scope level.
Example: "site".

Allowed values:
'site', 'account', 'group', 'global'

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

Endpoint : GET /web/api/v2.1/detection-library/platform-rules/settings
Required permissions : Custom Rules.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibraryPlatformRulesSettings.html)

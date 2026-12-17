---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: AutoUpgradePolicy
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Get-SentinelOneUpgradePolicyAvailablePackages.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneUpgradePolicyAvailablePackages
---

# Get-SentinelOneUpgradePolicyAvailablePackages

## SYNOPSIS

Get Available Packages

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneUpgradePolicyAvailablePackages [-ScopeLevel] <string> [-OsType] <string>
 [[-ScopeId] <string>] [[-DisplayNameContains] <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1UpgradePolicyAvailablePackages

## DESCRIPTION

The Get-SentinelOneUpgradePolicyAvailablePackages cmdlet invokes the GET method of the /web/api/v2.1/upgrade-policy/available-packages endpoint (Get Available Packages)

Get Available Packages

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneUpgradePolicyAvailablePackages -ScopeLevel 'Example' -OsType 'Example'
```

Returns the result of the /web/api/v2.1/upgrade-policy/available-packages endpoint

## PARAMETERS

### -DisplayNameContains

Partially match the name of the package, e.g.
'22.1 GA'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- displayName__contains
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

### -OsType

OS type, one of 'linux', 'macos' or 'windows'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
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

### -ScopeId

Scope ID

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

### -ScopeLevel

Scope level, one of 'account', 'group', 'site' or 'tenant'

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

Endpoint : GET /web/api/v2.1/upgrade-policy/available-packages
Required permissions : Auto-Upgrade Policy.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Get-SentinelOneUpgradePolicyAvailablePackages.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: AutoUpgradePolicy
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Get-SentinelOneUpgradePolicyAllPoliciesCount.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneUpgradePolicyAllPoliciesCount
---

# Get-SentinelOneUpgradePolicyAllPoliciesCount

## SYNOPSIS

All Policies OS Count

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneUpgradePolicyAllPoliciesCount [-ScopeLevel] <string> [[-ScopeId] <string>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1UpgradePolicyAllPoliciesCount

## DESCRIPTION

The Get-SentinelOneUpgradePolicyAllPoliciesCount cmdlet invokes the GET method of the /web/api/v2.1/upgrade-policy/all-policies-count endpoint (All Policies OS Count)

Get the number of all policies for each OS from the given scope and the inherited scopes

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneUpgradePolicyAllPoliciesCount -ScopeLevel 'Example'
```

Returns the result of the /web/api/v2.1/upgrade-policy/all-policies-count endpoint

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

Scope ID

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

Endpoint : GET /web/api/v2.1/upgrade-policy/all-policies-count
Required permissions : Auto-Upgrade Policy.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Get-SentinelOneUpgradePolicyAllPoliciesCount.html)

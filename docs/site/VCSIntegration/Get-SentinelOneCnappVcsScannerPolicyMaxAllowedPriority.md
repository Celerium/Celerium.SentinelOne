---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: VCSIntegration
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority
---

# Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority

## SYNOPSIS

Get max allowed priority

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority [-ScopeType] <string> [-ScopeIds] <string>
 [-TargetScopeType] <string> [-TargetScopeId] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1CnappVcsScannerPolicyMaxAllowedPriority

## DESCRIPTION

The Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority cmdlet invokes the GET method of the /web/api/v2.1/cnapp/vcs/scanner-policy/max-allowed-priority endpoint (Get max allowed priority)

This endpoint returns the maximum allowed value for the priority in scanner policies.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority -ScopeType 'Example' -ScopeIds '1234567890' -TargetScopeType 'Example' -TargetScopeId '1234567890'
```

Returns the result of the /web/api/v2.1/cnapp/vcs/scanner-policy/max-allowed-priority endpoint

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

### -ScopeIds

Defines the scopeIds value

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

### -ScopeType

Defines the scopeType value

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

### -TargetScopeId

Defines the targetScopeId value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -TargetScopeType

Defines the targetScopeType value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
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

Endpoint : GET /web/api/v2.1/cnapp/vcs/scanner-policy/max-allowed-priority
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority.html)

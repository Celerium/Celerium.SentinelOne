---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RemoteOps
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteScriptsGuardrailsConfiguration.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRemoteScriptsGuardrailsConfiguration
---

# Get-SentinelOneRemoteScriptsGuardrailsConfiguration

## SYNOPSIS

Gets a guardrails configuration for a given scope

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRemoteScriptsGuardrailsConfiguration [-ScopeId] <string> [-ScopeLevel] <string>
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RemoteScriptsGuardrailsConfiguration

## DESCRIPTION

The Get-SentinelOneRemoteScriptsGuardrailsConfiguration cmdlet invokes the GET method of the /web/api/v2.1/remote-scripts/guardrails/configuration endpoint (Gets a guardrails configuration for a given scope)

Gets a guardrails configuration for a given scope

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRemoteScriptsGuardrailsConfiguration -ScopeId '1234567890' -ScopeLevel 'account'
```

Returns the result of the /web/api/v2.1/remote-scripts/guardrails/configuration endpoint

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

Scope ID.
Example: "225494730938493804".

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

### -ScopeLevel

Scope level.
Example: "account".

Allowed values:
'account', 'site', 'group'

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/remote-scripts/guardrails/configuration
Required permissions : Remote Script Orchestration.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteScriptsGuardrailsConfiguration.html)

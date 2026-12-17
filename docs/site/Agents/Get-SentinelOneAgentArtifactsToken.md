---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Agents
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentArtifactsToken.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneAgentArtifactsToken
---

# Get-SentinelOneAgentArtifactsToken

## SYNOPSIS

List Access Tokens

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneAgentArtifactsToken [[-ScopeLevel] <string>] [[-ScopeId] <long>] [[-Limit] <long>]
 [[-Offset] <long>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1AgentArtifactsToken

## DESCRIPTION

The Get-SentinelOneAgentArtifactsToken cmdlet invokes the GET method of the /web/api/v2.1/agent-artifacts/token endpoint (List Access Tokens)

Lists valid access tokens for the S1 Agent Artifacts Repository, with the option to filter by scope

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneAgentArtifactsToken
```

Returns the result of the /web/api/v2.1/agent-artifacts/token endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneAgentArtifactsToken -Limit 10
```

Returns the result of the /web/api/v2.1/agent-artifacts/token endpoint limited to the defined number of items

## PARAMETERS

### -Limit

The number of tokens to return, for example: '10'.
Optional

```yaml
Type: System.Int64
DefaultValue: 0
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

### -Offset

The number of tokens to skip before starting to collect the result, for example: '2'.
Optional

```yaml
Type: System.Int64
DefaultValue: 0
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

Scope id to list the tokens for, example: '983604236220743370'

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- scope_id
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

Scope level to list the tokens for.
Possible values: 'site', 'account', 'tenant'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- scope_level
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/agent-artifacts/token
Required permissions : Agent Artifacts.listAccessTokens

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentArtifactsToken.html)

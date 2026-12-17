---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Agents
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentsProcesses.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneAgentsProcesses
---

# Get-SentinelOneAgentsProcesses

## SYNOPSIS

Processes

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneAgentsProcesses [-Ids] <string[]> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1AgentsProcesses

## DESCRIPTION

The Get-SentinelOneAgentsProcesses cmdlet invokes the GET method of the /web/api/v2.1/agents/processes endpoint (Processes)

[OBSOLETE] Returns empty array.
To get processes of an Agent, see Applications.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneAgentsProcesses -Ids '1234567890'
```

Returns the result of the /web/api/v2.1/agents/processes endpoint

## PARAMETERS

### -Ids

Agent ID list.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/agents/processes
Required permissions : Endpoints.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentsProcesses.html)

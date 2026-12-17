---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RemoteOps
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsDataExporterResults.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRemoteOpsDataExporterResults
---

# Get-SentinelOneRemoteOpsDataExporterResults

## SYNOPSIS

Get results sent to data exporter

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRemoteOpsDataExporterResults [-AgentId] <string> [[-TaskId] <string>]
 [[-MaliciousGroupId] <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RemoteOpsDataExporterResults

## DESCRIPTION

The Get-SentinelOneRemoteOpsDataExporterResults cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/data-exporter/results endpoint (Get results sent to data exporter)

Get results sent to data exporter

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRemoteOpsDataExporterResults -AgentId '1234567890'
```

Returns the result of the /web/api/v2.1/remote-ops/data-exporter/results endpoint

## PARAMETERS

### -AgentId

Id of the agent the data came from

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

### -MaliciousGroupId

Threat malicious group id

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

### -TaskId

Task id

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/remote-ops/data-exporter/results
Required permissions : N/A
Optional permissions : Remote Script Orchestration.view, Remote Ops Forensics.view, Remote Script Orchestration.viewDestinationResults


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsDataExporterResults.html)

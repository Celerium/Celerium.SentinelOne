---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Agents
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentsUploadsById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneAgentsUploadsById
---

# Get-SentinelOneAgentsUploadsById

## SYNOPSIS

Export Agent Logs

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneAgentsUploadsById [-AgentId] <string> [-ActivityId] <string> [-OutFile <string>]
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1AgentsUploadsById

## DESCRIPTION

The Get-SentinelOneAgentsUploadsById cmdlet invokes the GET method of the /web/api/v2.1/agents/{agent_id}/uploads/{activity_id} endpoint (Export Agent Logs)

Get Agent logs from Agents that match the filter.
You can filter by Agent ID (run "agents" to get the ID) or by Activity ID (run "activities/types" to get the Activity ID).
Send the logs to SentinelOne Support for assistance.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneAgentsUploadsById -AgentId '1234567890' -ActivityId '1234567890'
```

Returns the result of the /web/api/v2.1/agents/{agent_id}/uploads/{activity_id} endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneAgentsUploadsById -AgentId '1234567890' -ActivityId '1234567890' -OutFile '.\download.zip'
```

Saves the file of the /web/api/v2.1/agents/{agent_id}/uploads/{activity_id} endpoint to the defined path

## PARAMETERS

### -ActivityId

ID of activity that logs files uploaded by agent.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- activity_id
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentId

Agent ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agent_id
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OutFile

Saves the downloaded file to the defined path & returns the file object

When not defined the file is returned as a byte array (or as text for a text file)

```yaml
Type: System.String
DefaultValue: ''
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/agents/{agent_id}/uploads/{activity_id}
Required permissions : Endpoints.view
Optional permissions : Endpoints.fileFetch, Endpoints.FetchLogs, Endpoints.downloadRemoteShellTranscript, Threats.deleteQuarantinedFile


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentsUploadsById.html)

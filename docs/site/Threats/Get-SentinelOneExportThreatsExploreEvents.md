---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Threats
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneExportThreatsExploreEvents.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneExportThreatsExploreEvents
---

# Get-SentinelOneExportThreatsExploreEvents

## SYNOPSIS

Export Events

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneExportThreatsExploreEvents [-ThreatId] <string> -Format <string>
 [-EventTypes <string[]>] [-EventSubTypes <string[]>] [-EventId <string>]
 [-ProcessNameLike <string>] [-AiSessionId <string>] [-AiPromptId <string>] [-AiToolCallId <string>]
 [-AiToolName <string>] [-AiVerdict <string>] [-AiSkillIds <string[]>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ExportThreatsExploreEvents

## DESCRIPTION

The Get-SentinelOneExportThreatsExploreEvents cmdlet invokes the GET method of the /web/api/v2.1/export/threats/{threat_id}/explore/events endpoint (Export Events)

Export threat events in CSV or JSON format.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneExportThreatsExploreEvents -ThreatId '1234567890' -Format 'json'
```

Returns the result of the /web/api/v2.1/export/threats/{threat_id}/explore/events endpoint

## PARAMETERS

### -AiPromptId

Filter AI agent events by prompt ID (also includes its session and its loaded skills)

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

### -AiSessionId

Filter AI agent events by session ID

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

### -AiSkillIds

Filter AI agent events by skill ID, comma-separated (also includes their session)

```yaml
Type: System.String[]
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

### -AiToolCallId

Filter AI agent events by tool call ID (also includes its prompt)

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

### -AiToolName

Filter AI agent events by tool name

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

### -AiVerdict

Filter AI agent events by verdict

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

### -EventId

Filter by a specific process key and its children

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

### -EventSubTypes

Filter events by sub-type.
Example: "PROCESSCREATION".

Allowed values: 40 values are accepted, use tab completion to view them

```yaml
Type: System.String[]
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

### -EventTypes

Filter events by type.
Example: "events".

Allowed values:
'events', 'file', 'ip', 'url', 'dns', 'process', 'registry', 'scheduled_task', 'logins', 'indicators', 'module', 'ai_agent'

```yaml
Type: System.String[]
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

### -Format

Exported file format.
Example: "json".

Allowed values:
'json', 'csv'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ProcessNameLike

Filter by process name (substring)

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- processName__like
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

### -ThreatId

Threat ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- threat_id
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

Endpoint : GET /web/api/v2.1/export/threats/{threat_id}/explore/events
Required permissions : Threats.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneExportThreatsExploreEvents.html)

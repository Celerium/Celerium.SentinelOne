---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Threats
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneExportThreatsTimeline.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneExportThreatsTimeline
---

# Get-SentinelOneExportThreatsTimeline

## SYNOPSIS

Export Threat Timeline

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneExportThreatsTimeline [-ThreatId] <string> [-SiteIds <string[]>]
 [-AccountIds <string[]>] [-GroupIds <string[]>] [-Query <string>] [-ActivityTypes <string[]>]
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ExportThreatsTimeline

## DESCRIPTION

The Get-SentinelOneExportThreatsTimeline cmdlet invokes the GET method of the /web/api/v2.1/export/threats/{threat_id}/timeline endpoint (Export Threat Timeline)

Export a threat's timeline.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneExportThreatsTimeline -ThreatId '1234567890'
```

Returns the result of the /web/api/v2.1/export/threats/{threat_id}/timeline endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneExportThreatsTimeline -ThreatId '1234567890' -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/export/threats/{threat_id}/timeline endpoint limited to the defined SiteIds scope

## PARAMETERS

### -AccountIds

List of Account IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

### -ActivityTypes

Return only these activity codes (comma-separated list).
Example: "52,53,71,72".

Allowed values: 810 values are accepted, use tab completion to view them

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

### -GroupIds

List of Group IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

### -Query

Full text search for fields: hash, primary_description, secondary_description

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

### -SiteIds

List of Site IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

Endpoint : GET /web/api/v2.1/export/threats/{threat_id}/timeline
Required permissions : Threats.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneExportThreatsTimeline.html)

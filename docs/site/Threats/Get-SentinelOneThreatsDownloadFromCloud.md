---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Threats
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreatsDownloadFromCloud.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneThreatsDownloadFromCloud
---

# Get-SentinelOneThreatsDownloadFromCloud

## SYNOPSIS

Download from cloud

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneThreatsDownloadFromCloud [-ThreatId] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ThreatsDownloadFromCloud

## DESCRIPTION

The Get-SentinelOneThreatsDownloadFromCloud cmdlet invokes the GET method of the /web/api/v2.1/threats/{threat_id}/download-from-cloud endpoint (Download from cloud)

Download threat file from cloud.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneThreatsDownloadFromCloud -ThreatId '1234567890'
```

Returns the result of the /web/api/v2.1/threats/{threat_id}/download-from-cloud endpoint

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

Endpoint : GET /web/api/v2.1/threats/{threat_id}/download-from-cloud
Required permissions : Threats.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreatsDownloadFromCloud.html)

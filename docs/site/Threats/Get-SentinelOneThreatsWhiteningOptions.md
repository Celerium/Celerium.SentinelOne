---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Threats
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreatsWhiteningOptions.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneThreatsWhiteningOptions
---

# Get-SentinelOneThreatsWhiteningOptions

## SYNOPSIS

Exclusion Options

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneThreatsWhiteningOptions [-ThreatId] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ThreatsWhiteningOptions

## DESCRIPTION

The Get-SentinelOneThreatsWhiteningOptions cmdlet invokes the GET method of the /web/api/v2.1/threats/{threat_id}/whitening-options endpoint (Exclusion Options)

Get the Exclusion types that can be created from the detection data.
For example, if a threat is a file with a detected SHA1 hash and pathname, the values of the whiteningOptions in the response are "path" and "file_hash".
This command requires the ID of the threat, which you can get from "threats" (see Get Threats).
To create an Exclusion, see Exclusions.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneThreatsWhiteningOptions -ThreatId '1234567890'
```

Returns the result of the /web/api/v2.1/threats/{threat_id}/whitening-options endpoint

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

Endpoint : GET /web/api/v2.1/threats/{threat_id}/whitening-options
Required permissions : Threats.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreatsWhiteningOptions.html)

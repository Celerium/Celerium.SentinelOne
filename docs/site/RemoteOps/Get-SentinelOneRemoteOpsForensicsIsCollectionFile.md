---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RemoteOps
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsIsCollectionFile.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRemoteOpsForensicsIsCollectionFile
---

# Get-SentinelOneRemoteOpsForensicsIsCollectionFile

## SYNOPSIS

Check if collection file exists for given storyline

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRemoteOpsForensicsIsCollectionFile [-Storyline] <string> [-AgentId] <string> [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RemoteOpsForensicsIsCollectionFile

## DESCRIPTION

The Get-SentinelOneRemoteOpsForensicsIsCollectionFile cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/forensics/is-collection-file endpoint (Check if collection file exists for given storyline)

Check if collection file exists for given storyline

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRemoteOpsForensicsIsCollectionFile -Storyline 'Example' -AgentId '1234567890'
```

Returns the result of the /web/api/v2.1/remote-ops/forensics/is-collection-file endpoint

## PARAMETERS

### -AgentId

Agent's ID.
Example: "225494730938493804".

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

### -Storyline

Storyline ID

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/remote-ops/forensics/is-collection-file
Required permissions : Remote Ops Forensics.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsIsCollectionFile.html)

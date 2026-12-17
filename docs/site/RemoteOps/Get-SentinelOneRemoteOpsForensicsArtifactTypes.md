---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RemoteOps
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsArtifactTypes.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRemoteOpsForensicsArtifactTypes
---

# Get-SentinelOneRemoteOpsForensicsArtifactTypes

## SYNOPSIS

Get list of supported artifact types

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRemoteOpsForensicsArtifactTypes [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RemoteOpsForensicsArtifactTypes

## DESCRIPTION

The Get-SentinelOneRemoteOpsForensicsArtifactTypes cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/forensics/artifact-types endpoint (Get list of supported artifact types)

Return a complete list of supported artifact types

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRemoteOpsForensicsArtifactTypes
```

Returns the result of the /web/api/v2.1/remote-ops/forensics/artifact-types endpoint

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/remote-ops/forensics/artifact-types
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsArtifactTypes.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RemoteOps
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsCollectionProfilesById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRemoteOpsForensicsCollectionProfilesById
---

# Get-SentinelOneRemoteOpsForensicsCollectionProfilesById

## SYNOPSIS

Get Collection profile by ID

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRemoteOpsForensicsCollectionProfilesById [-ProfileId] <string> [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RemoteOpsForensicsCollectionProfilesById

## DESCRIPTION

The Get-SentinelOneRemoteOpsForensicsCollectionProfilesById cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/forensics/collection-profiles/{profile_id} endpoint (Get Collection profile by ID)

Get contents of an existing Forensics Collection profile, including specification of artifacts to be collected and profile metadata.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRemoteOpsForensicsCollectionProfilesById -ProfileId '1234567890'
```

Returns the result of the /web/api/v2.1/remote-ops/forensics/collection-profiles/{profile_id} endpoint

## PARAMETERS

### -ProfileId

Profile ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- profile_id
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

Endpoint : GET /web/api/v2.1/remote-ops/forensics/collection-profiles/{profile_id}
Required permissions : Remote Ops Forensics.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsCollectionProfilesById.html)

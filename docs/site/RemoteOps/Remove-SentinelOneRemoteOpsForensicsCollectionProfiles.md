---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RemoteOps
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Remove-SentinelOneRemoteOpsForensicsCollectionProfiles.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneRemoteOpsForensicsCollectionProfiles
---

# Remove-SentinelOneRemoteOpsForensicsCollectionProfiles

## SYNOPSIS

Delete Collection profiles

## SYNTAX

### __AllParameterSets

```
Remove-SentinelOneRemoteOpsForensicsCollectionProfiles [[-Data] <Object>] [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1RemoteOpsForensicsCollectionProfiles

## DESCRIPTION

The Remove-SentinelOneRemoteOpsForensicsCollectionProfiles cmdlet invokes the DELETE method of the /web/api/v2.1/remote-ops/forensics/collection-profiles endpoint (Delete Collection profiles)

Delete multiple Forensics Collection profiles.
The profiles that are not possible to delete (e.g.
bundled profiles by S1, non-existing or user does not have proper permissions) are skipped.
Contents of successfully deleted profiles are returned in response.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneRemoteOpsForensicsCollectionProfiles -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/remote-ops/forensics/collection-profiles endpoint without sending it

## PARAMETERS

### -Confirm

Prompts you for confirmation before running the cmdlet.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cf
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

### -Data

Defines the request body.
Accepts a hashtable, an object, or a JSON string

Body properties:
- data (object) - Data
- filter (object) - Filter
    Properties: accountIds, ids, siteIds

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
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

### -WhatIf

Runs the command in a mode that only reports what would happen without performing the actions.

```yaml
Type: System.Management.Automation.SwitchParameter
DefaultValue: ''
SupportsWildcards: false
Aliases:
- wi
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

Endpoint : DELETE /web/api/v2.1/remote-ops/forensics/collection-profiles
Required permissions : Remote Ops Forensics.delete


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Remove-SentinelOneRemoteOpsForensicsCollectionProfiles.html)

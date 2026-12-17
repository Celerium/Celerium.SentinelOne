---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RemoteOps
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles
---

# Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles

## SYNOPSIS

Delete multiple Destination profiles by ID / Delete Destination profile by ID

## SYNTAX

### List (Default)

```
Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles [-Data <Object>] [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

### ById

```
Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles [-ProfileId] <string> [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1RemoteOpsDataExporterDestinationProfiles
  - Remove-S1RemoteOpsDataExporterDestinationProfilesById
  - Remove-SentinelOneRemoteOpsDataExporterDestinationProfilesById

## DESCRIPTION

Parameter set [ List ] - The Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles cmdlet invokes the DELETE method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint (Delete multiple Destination profiles by ID)

Delete multiple Destination profiles.
The profiles that are not possible to delete (e.g.non-existing or user does not have proper permissions) are skipped.
IDs of successfully deleted profiles are returned in response.

Parameter set [ ById ] - The Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles cmdlet invokes the DELETE method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id} endpoint (Delete Destination profile by ID)

Delete Destination profile with specified ID.
If the profile was used as default for a scope, the last created profile will be marked as default for that scope.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint without sending it

### EXAMPLE 2

```powershell
Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles -ProfileId '1234567890' -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id} endpoint without sending it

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
    Properties: ids

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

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
- Name: ById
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : DELETE /web/api/v2.1/remote-ops/data-exporter/destination-profiles
Endpoint : DELETE /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id}
Required permissions : Remote Script Orchestration.manageDestinationCredentials


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles.html)

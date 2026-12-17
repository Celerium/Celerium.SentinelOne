---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RemoteOps
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Set-SentinelOneRemoteOpsDataExporterDestinationProfiles.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneRemoteOpsDataExporterDestinationProfiles
---

# Set-SentinelOneRemoteOpsDataExporterDestinationProfiles

## SYNOPSIS

Create new Destination profile

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneRemoteOpsDataExporterDestinationProfiles [[-Data] <Object>] [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1RemoteOpsDataExporterDestinationProfiles

## DESCRIPTION

The Set-SentinelOneRemoteOpsDataExporterDestinationProfiles cmdlet invokes the POST method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint (Create new Destination profile)

Create Destination profile inside specified scope.
If the created profile is requested to be default, the default profile of the specified scope is overriden.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneRemoteOpsDataExporterDestinationProfiles -WhatIf
```

Shows the POST request to the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint without sending it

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
- apiKey (string) - Write key of api account to upload data
- apiUrl (string) - URL of api instance to upload the events
- destination (string) - Destination profile type
- isDefault (boolean) - Flag if the profile should be marked as default in it's scope
- name (string) - Destination profile name
- scopeId (string) - Scope ID to store the Destination profile
- scopeLevel (string) - Scope level to store the Destination profile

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

Endpoint : POST /web/api/v2.1/remote-ops/data-exporter/destination-profiles
Required permissions : Remote Script Orchestration.manageDestinationCredentials


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Set-SentinelOneRemoteOpsDataExporterDestinationProfiles.html)

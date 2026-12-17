---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: RemoteOps
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsDataExporterDestinationProfiles.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRemoteOpsDataExporterDestinationProfiles
---

# Get-SentinelOneRemoteOpsDataExporterDestinationProfiles

## SYNOPSIS

Get available Destination profiles / Get Destination profile by ID

## SYNTAX

### List (Default)

```
Get-SentinelOneRemoteOpsDataExporterDestinationProfiles [-ScopeLevel <string>] [-ScopeId <string>]
 [-Raw] [<CommonParameters>]
```

### ById

```
Get-SentinelOneRemoteOpsDataExporterDestinationProfiles [-ProfileId] <string> [-ScopeLevel <string>]
 [-ScopeId <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RemoteOpsDataExporterDestinationProfiles
  - Get-S1RemoteOpsDataExporterDestinationProfilesById
  - Get-SentinelOneRemoteOpsDataExporterDestinationProfilesById

## DESCRIPTION

Parameter set [ List ] - The Get-SentinelOneRemoteOpsDataExporterDestinationProfiles cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint (Get available Destination profiles)

Get Destination profiles available for the specified scope.
The profiles are inherited downwards, e.g.
the profiles from parent Account and Tenant scopes are available for a Site.
At most one of returned destination profiles will be marked as default for the scope.
If the scope does not have default profile defined, it's inherited from the higher scope, unless inheritance was broken

Parameter set [ ById ] - The Get-SentinelOneRemoteOpsDataExporterDestinationProfiles cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id} endpoint (Get Destination profile by ID)

Get Destination profile with specified ID

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRemoteOpsDataExporterDestinationProfiles
```

Returns the result of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneRemoteOpsDataExporterDestinationProfiles -ProfileId '1234567890'
```

Returns the result of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id} endpoint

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

### -ScopeId

Scope ID to get Destination profiles configuration.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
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

### -ScopeLevel

Scope level to get Destination profile configuration.
Example: "tenant".

Allowed values:
'tenant', 'account', 'site', 'group'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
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

Endpoint : GET /web/api/v2.1/remote-ops/data-exporter/destination-profiles
Endpoint : GET /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id}
Required permissions : Remote Script Orchestration.viewDestinationCredentials, Remote Script Orchestration.manageDestinationCredentials


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsDataExporterDestinationProfiles.html)

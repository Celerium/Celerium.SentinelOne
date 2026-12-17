---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ApplicationRisk
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ApplicationRisk/Get-SentinelOneExportInstalledApplications.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneExportInstalledApplications
---

# Get-SentinelOneExportInstalledApplications

## SYNOPSIS

Export Applications

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneExportInstalledApplications [[-SiteIds] <string[]>] [[-AccountIds] <string[]>]
 [[-GroupIds] <string[]>] [[-Ids] <string[]>] [[-OsTypes] <string[]>] [[-OsTypesNin] <string[]>]
 [[-AgentMachineTypes] <string[]>] [[-AgentMachineTypesNin] <string[]>]
 [[-InstalledAtBetween] <string>] [[-Types] <string[]>] [[-TypesNin] <string[]>]
 [[-RiskLevels] <string[]>] [[-RiskLevelsNin] <string[]>] [[-SizeBetween] <string>]
 [[-AgentIsDecommissioned] <bool[]>] [[-NameContains] <string[]>] [[-VersionContains] <string[]>]
 [[-PublisherContains] <string[]>] [[-AgentComputerNameContains] <string[]>]
 [[-AgentUuidContains] <string[]>] [[-AgentOsVersionContains] <string[]>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ExportInstalledApplications

## DESCRIPTION

The Get-SentinelOneExportInstalledApplications cmdlet invokes the GET method of the /web/api/v2.1/export/installed-applications endpoint (Export Applications)

Export the list of applications installed on endpoints with Application Risk-enabled Agents and their properties, including the CVEs for each application that requires a patch.
The CSV file is stored on the Management.
Application Risk requires Complete SKU.
This feature is in EA.
To join the EA program, contact your SentinelOne Sales Rep.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneExportInstalledApplications
```

Returns the result of the /web/api/v2.1/export/installed-applications endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneExportInstalledApplications -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/export/installed-applications endpoint limited to the defined SiteIds scope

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
  Position: 1
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentComputerNameContains

Free-text filter by computer name (supports multiple values).
Example: "john-office,WIN".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentComputerName__contains
ParameterSets:
- Name: (All)
  Position: 18
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentIsDecommissioned

Include active agents, decommissioned or both.
Example: "True,False".

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 14
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentMachineTypes

Filter by endpoint machine types.
Example: "unknown".

Allowed values:
'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 6
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentMachineTypesNin

Filter not by endpoint machine types.
Example: "unknown".

Allowed values:
'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 7
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentOsVersionContains

Free-text filter by OS full name and version (supports multiple values).
Example: "Service Pack 1".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentOsVersion__contains
ParameterSets:
- Name: (All)
  Position: 20
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentUuidContains

Free-text filter by agent UUID (supports multiple values).
Example: "e92-01928,b055".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentUuid__contains
ParameterSets:
- Name: (All)
  Position: 19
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
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Ids

Filter by application IDs.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -InstalledAtBetween

Filter by installation date range

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- installedAt__between
ParameterSets:
- Name: (All)
  Position: 8
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -NameContains

Free-text filter by application name (supports multiple values).
Example: "calc".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- name__contains
ParameterSets:
- Name: (All)
  Position: 15
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsTypes

Filter by OS types.
Example: "windows_legacy".

Allowed values:
'windows_legacy', 'macos', 'linux', 'windows'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsTypesNin

Filter not by OS types.
Example: "windows_legacy".

Allowed values:
'windows_legacy', 'macos', 'linux', 'windows'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PublisherContains

Free-text filter by application publisher (supports multiple values).
Example: "Sentinel".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- publisher__contains
ParameterSets:
- Name: (All)
  Position: 17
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

### -RiskLevels

Filter by risk.
Example: "none".

Allowed values:
'none', 'low', 'medium', 'high', 'critical'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 11
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RiskLevelsNin

Filter not by risk.
Example: "none".

Allowed values:
'none', 'low', 'medium', 'high', 'critical'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 12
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
  Position: 0
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SizeBetween

Filter by application size range (bytes).
Example: "1024-104856".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- size__between
ParameterSets:
- Name: (All)
  Position: 13
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Types

Filter by application types.
Example: "app".

Allowed values:
'app', 'kb', 'patch', 'chromeExtension', 'edgeExtension', 'firefoxExtension', 'safariExtension'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 9
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -TypesNin

Filter not by application types.
Example: "app".

Allowed values:
'app', 'kb', 'patch', 'chromeExtension', 'edgeExtension', 'firefoxExtension', 'safariExtension'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 10
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -VersionContains

Free-text filter by application version (supports multiple values).
Example: "1.22.333,build".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- version__contains
ParameterSets:
- Name: (All)
  Position: 16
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

Endpoint : GET /web/api/v2.1/export/installed-applications
Required permissions : Applications Page.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationRisk/Get-SentinelOneExportInstalledApplications.html)

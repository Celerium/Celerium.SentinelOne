---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Updates
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Updates/Get-SentinelOneUpdateAgentLatestPackages.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneUpdateAgentLatestPackages
---

# Get-SentinelOneUpdateAgentLatestPackages

## SYNOPSIS

Latest Packages by OS

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneUpdateAgentLatestPackages [[-SiteIds] <string[]>] [[-AccountIds] <string[]>]
 [[-PackageType] <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1UpdateAgentLatestPackages

## DESCRIPTION

The Get-SentinelOneUpdateAgentLatestPackages cmdlet invokes the GET method of the /web/api/v2.1/update/agent/latest-packages endpoint (Latest Packages by OS)

[DEPRECATED] Use "Latest packages" API call instead ("GET /web/api/v2.1/update/agent/packages").

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneUpdateAgentLatestPackages
```

Returns the result of the /web/api/v2.1/update/agent/latest-packages endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneUpdateAgentLatestPackages -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/update/agent/latest-packages endpoint limited to the defined SiteIds scope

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

### -PackageType

Package type.
Example: "Agent".

Allowed values:
'Agent', 'Ranger', 'AgentAndRanger'

```yaml
Type: System.String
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/update/agent/latest-packages
Required permissions : Packages.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Updates/Get-SentinelOneUpdateAgentLatestPackages.html)

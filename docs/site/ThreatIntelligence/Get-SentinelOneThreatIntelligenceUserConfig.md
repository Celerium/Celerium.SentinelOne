---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ThreatIntelligence
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Get-SentinelOneThreatIntelligenceUserConfig.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneThreatIntelligenceUserConfig
---

# Get-SentinelOneThreatIntelligenceUserConfig

## SYNOPSIS

Get Threat Intelligence user config

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneThreatIntelligenceUserConfig [[-SiteIds] <string[]>] [[-AccountIds] <string[]>]
 [[-Tenant] <bool>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ThreatIntelligenceUserConfig

## DESCRIPTION

The Get-SentinelOneThreatIntelligenceUserConfig cmdlet invokes the GET method of the /web/api/v2.1/threat-intelligence/user-config endpoint (Get Threat Intelligence user config)

Get the Threat Intelligence user config that match the filter.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneThreatIntelligenceUserConfig
```

Returns the result of the /web/api/v2.1/threat-intelligence/user-config endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneThreatIntelligenceUserConfig -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/threat-intelligence/user-config endpoint limited to the defined SiteIds scope

## PARAMETERS

### -AccountIds

List of Account IDs to filter by.
Example: "4,2,6,4,1,8,0,3,0,2,1,2,0,7,3,7,6,2".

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
Example: "4,2,6,4,1,8,0,3,0,2,1,2,0,7,3,7,6,2".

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

### -Tenant

Indicates a tenant scope request

```yaml
Type: System.Boolean
DefaultValue: False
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/threat-intelligence/user-config
Required permissions : Threat Intelligence.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Get-SentinelOneThreatIntelligenceUserConfig.html)

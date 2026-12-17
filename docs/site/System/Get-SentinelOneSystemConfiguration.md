---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: System
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemConfiguration.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSystemConfiguration
---

# Get-SentinelOneSystemConfiguration

## SYNOPSIS

Get System Config

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSystemConfiguration [[-SiteIds] <string[]>] [[-AccountIds] <string[]>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SystemConfiguration

## DESCRIPTION

The Get-SentinelOneSystemConfiguration cmdlet invokes the GET method of the /web/api/v2.1/system/configuration endpoint (Get System Config)

Get the configuration of your SentinelOne system.
The response shows basic information of the deployed SKUs and licenses, 2FA, and the Management URL.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSystemConfiguration
```

Returns the result of the /web/api/v2.1/system/configuration endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneSystemConfiguration -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/system/configuration endpoint limited to the defined SiteIds scope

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

Endpoint : GET /web/api/v2.1/system/configuration
Required permissions : Configuration.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/System/Get-SentinelOneSystemConfiguration.html)

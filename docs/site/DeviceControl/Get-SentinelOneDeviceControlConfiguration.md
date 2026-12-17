---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DeviceControl
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Get-SentinelOneDeviceControlConfiguration.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneDeviceControlConfiguration
---

# Get-SentinelOneDeviceControlConfiguration

## SYNOPSIS

Get Configuration

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneDeviceControlConfiguration [[-AccountIds] <string[]>] [[-SiteIds] <string[]>]
 [[-GroupIds] <string[]>] [[-Tenant] <bool>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1DeviceControlConfiguration

## DESCRIPTION

The Get-SentinelOneDeviceControlConfiguration cmdlet invokes the GET method of the /web/api/v2.1/device-control/configuration endpoint (Get Configuration)

Get Device Control configuration for a given scope.
To filter the results for a scope:
* Global - Make sure "tenant" is "true" and no other scope ID is given.
* Account - Make sure "tenant" is "false" and at least one Account ID is given.
* Site - Make sure "tenant" is "false" and at least one Site ID is given.<brDevice Control requires Control SKU.
It is not supported on Linux.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneDeviceControlConfiguration
```

Returns the result of the /web/api/v2.1/device-control/configuration endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneDeviceControlConfiguration -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/device-control/configuration endpoint limited to the defined AccountIds scope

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
  Position: 0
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
  Position: 1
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
  Position: 3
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

Endpoint : GET /web/api/v2.1/device-control/configuration
Required permissions : Device Control.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Get-SentinelOneDeviceControlConfiguration.html)

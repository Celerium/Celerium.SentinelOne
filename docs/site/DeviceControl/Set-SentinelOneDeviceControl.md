---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DeviceControl
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Set-SentinelOneDeviceControl.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneDeviceControl
---

# Set-SentinelOneDeviceControl

## SYNOPSIS

Create Device Control Rule

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneDeviceControl [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1DeviceControl

## DESCRIPTION

The Set-SentinelOneDeviceControl cmdlet invokes the POST method of the /web/api/v2.1/device-control endpoint (Create Device Control Rule)

Use this command to create a new Device Control rule.
These rules allow or block devices, based on device identifiers.
Rules apply to a scope: Global (tenant), Account, Site, or Group.
To learn details of the fields, see https://support.sentinelone.com/hc/en-us/articles/360023338494.
Recommended: Before you begin, see Device Control Known Limitations: https://support.sentinelone.com/hc/en-us/articles/360021104114.
Device Control requires Control SKU.
Linux Agents do not support Device Control.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneDeviceControl -WhatIf
```

Shows the POST request to the /web/api/v2.1/device-control endpoint without sending it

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
    Properties: accessPermission, action, bluetoothAddress, deviceClass, deviceId, deviceInformationServiceInfoKey, deviceInformationServiceInfoValue, deviceName, gattService, interface, manufacturerName, minorClasses, productId, ruleName, ruleType, serviceClass, status, uid, vendorId, version
- filter (object) - Filter
    Properties: accountIds, groupIds, siteIds, tenant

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

Endpoint : POST /web/api/v2.1/device-control
Required permissions : Device Control.create


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Set-SentinelOneDeviceControl.html)

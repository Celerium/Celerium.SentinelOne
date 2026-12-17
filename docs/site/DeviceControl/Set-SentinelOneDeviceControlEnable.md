---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DeviceControl
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Set-SentinelOneDeviceControlEnable.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneDeviceControlEnable
---

# Set-SentinelOneDeviceControlEnable

## SYNOPSIS

Enable/Disable Rules

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneDeviceControlEnable [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1DeviceControlEnable

## DESCRIPTION

The Set-SentinelOneDeviceControlEnable cmdlet invokes the PUT method of the /web/api/v2.1/device-control/enable endpoint (Enable/Disable Rules)

It is best practice to disable a rule rather than delete it.
Use this command to change the status of a rule between Enabled and Disabled.
Note: On Windows, if a USB device is already connected to an endpoint, new rules and rule changes do not affect it.
USB rules will apply the next time the device connects to the endpoint.
For Windows Bluetooth rules, the device and endpoint must be paired after the SentinelOne Agent that supports Bluetooth is installed or upgraded.
If the endpoint and device were already paired before the Agent supported bluetooth, reboot the endpoint to activate the rule, or re-pair the endpoint and device.
On macOS, changes apply to devices that are already connected to an endpoint.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneDeviceControlEnable -WhatIf
```

Shows the PUT request to the /web/api/v2.1/device-control/enable endpoint without sending it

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
    Properties: status
- filter (object) - Filter
    Properties: accessPermissions, accountIds, actions, bluetoothAddresses, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, deviceClasses, deviceIds, deviceInformationServiceInfoKeys, deviceNames, gattServices, groupIds, ids, interfaces, manufacturerNames, minorClasses, productIds, query, ruleName, scopes, serviceClasses, siteIds, ...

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

Endpoint : PUT /web/api/v2.1/device-control/enable
Required permissions : Device Control.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Set-SentinelOneDeviceControlEnable.html)

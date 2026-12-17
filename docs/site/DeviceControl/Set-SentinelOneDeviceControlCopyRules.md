---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DeviceControl
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Set-SentinelOneDeviceControlCopyRules.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneDeviceControlCopyRules
---

# Set-SentinelOneDeviceControlCopyRules

## SYNOPSIS

Copy Rules

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneDeviceControlCopyRules [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1DeviceControlCopyRules

## DESCRIPTION

The Set-SentinelOneDeviceControlCopyRules cmdlet invokes the POST method of the /web/api/v2.1/device-control/copy-rules endpoint (Copy Rules)

You can copy a set of Device Control rules to use in other Accounts, Sites, or Groups.
Copy the rules from a source Group, Site, or Account to target Groups, Sites, or Accounts.
Define the rules to copy with the filters.
To get the values for devices, run "unscoped".
To get Account IDs, run "accounts".
To get Site IDs, run "sites".
Device Control requires Control SKU.
Linux Agents do not support Device Control.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneDeviceControlCopyRules -WhatIf
```

Shows the POST request to the /web/api/v2.1/device-control/copy-rules endpoint without sending it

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
- data (array) - Data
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

Endpoint : POST /web/api/v2.1/device-control/copy-rules
Required permissions : N/A
Optional permissions : Device Control.view, Device Control.create


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DeviceControl/Set-SentinelOneDeviceControlCopyRules.html)

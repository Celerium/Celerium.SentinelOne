---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: NetworkDiscovery
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Set-SentinelOneRangerSettings.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneRangerSettings
---

# Set-SentinelOneRangerSettings

## SYNOPSIS

Update Network Discovery Settings

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneRangerSettings [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1RangerSettings

## DESCRIPTION

The Set-SentinelOneRangerSettings cmdlet invokes the PUT method of the /web/api/v2.1/ranger/settings endpoint (Update Network Discovery Settings)

Change the Network Discovery Settings.
Best Practice: Get the current settings before you change them.
See: Get Network Discovery Settings.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneRangerSettings -WhatIf
```

Shows the PUT request to the /web/api/v2.1/ranger/settings endpoint without sending it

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
    Properties: accountId, autoEnableNetworks, combineDevices, enabled, icmpScan, mdnsScan, minAgentsInNetworkToScan, multiScanSsdp, networkDecommissionValue, newNetworkInHours, rdnsScan, restrictions, scanOnlyLocalSubnets, scopeId, smbScan, snapshotPeriod, snmpScan, specificPorts, tcpPortScan, tcpPorts, udpPortScan, udpPorts, useFullDnsScan, usePeriodicSnapshots, useSpecificPorts
- filter (object) - Filter
    Properties: accountIds, siteIds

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

Endpoint : PUT /web/api/v2.1/ranger/settings
Required permissions : Ranger.manageNetworkDiscoverySettings


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Set-SentinelOneRangerSettings.html)

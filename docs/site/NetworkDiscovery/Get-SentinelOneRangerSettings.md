---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: NetworkDiscovery
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerSettings.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRangerSettings
---

# Get-SentinelOneRangerSettings

## SYNOPSIS

Get Network Discovery Settings

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRangerSettings [[-AccountIds] <string[]>] [[-SiteIds] <string[]>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RangerSettings

## DESCRIPTION

The Get-SentinelOneRangerSettings cmdlet invokes the GET method of the /web/api/v2.1/ranger/settings endpoint (Get Network Discovery Settings)

Network Discovery gives full visibility of all devices connected to your network.
Network Discovery scans your corporate environment to identify and manage connected devices, even those not protected by or supported by SentinelOne.
Network Discovery identifies devices as:
* Secured - End-user computer or laptop, or server, with a SentinelOne Agent.
* Unsecured - Endpoint of supported hardware and OS, without an Agent.
* Unsupported - Hardware or software that are not compatible with the SentinelOne Agent.
* Unknown - Network Discovery cannot determine if the device is Unsecured or Unsupported.
When you install Windows Agents with Network Discovery, the Agents can become scanners.
Selected scanners from networks that you enable for scanning find connected devices with passive and active scan techniques.
The scanners send the collected data to Network Discovery on the Management.
Network Discovery then runs fingerprinting to identify and classify unique devices and to update the Device Inventory Table in the Management Console.
With port scanning, it is important that you understand the legal and ethical considerations and that you document a Network Discovery plan and implementation.
See https://support.sentinelone.com/hc/en-us/articles/360041484913 > Legal Considerations and Proper Implementation.
Requirements: Network Discovery license, Cloud-based Management (not supported for On-Prem), Global user or Account user with scope access to the Account with a Network Discovery license.
Use this command to get the Network Discovery Settings for the Account of the given ID (run "accounts" to get an Account ID).
The Response shows if Network Discovery is enabled on the Account, the protocols and ports of the scans, and more:
* minAgentsInNetworkToScan - To help you determine which networks are corporate, Network Discovery looks at the number of secured endpoints (Agents) in a network.
If there are not enough Agents in a network - set by this parameter value - Network Discovery considers the network to be non-corporate and will not scan it.
* scanOnlyLocalSubnets - If false, Network Discovery scans remote subnets that do not have online Network Discovery scanners.
This will create network traffic through the corporate firewall (and between different corporate locations), which can impact network performance.
* usePeriodicSnapshots - A complete scan includes scanner port scanning and Network Discovery AI analysis of the scanner data to update the Device Inventory Snapshot.
If this setting is true, Network Discovery runs a new scan on an interval.
If snapshotPeriod is shorter, the data is more accurate.
If longer, there is better performance.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRangerSettings
```

Returns the result of the /web/api/v2.1/ranger/settings endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneRangerSettings -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/ranger/settings endpoint limited to the defined AccountIds scope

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/ranger/settings
Required permissions : Ranger.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerSettings.html)

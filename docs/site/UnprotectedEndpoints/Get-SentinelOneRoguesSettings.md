---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: UnprotectedEndpoints
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/UnprotectedEndpoints/Get-SentinelOneRoguesSettings.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRoguesSettings
---

# Get-SentinelOneRoguesSettings

## SYNOPSIS

Get Unprotected Endpoints Discovery Settings

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRoguesSettings [[-AccountIds] <string[]>] [[-SiteIds] <string[]>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RoguesSettings

## DESCRIPTION

The Get-SentinelOneRoguesSettings cmdlet invokes the GET method of the /web/api/v2.1/rogues/settings endpoint (Get Unprotected Endpoints Discovery Settings)

Unprotected Endpoints Discovery gives full visibility of all unsecured devices connected to your network.
Unprotected Endpoints Discovery scans your corporate environment to identify and manage connected devices, even those not protected by or supported by SentinelOne.
Unprotected Endpoints Discovery identifies devices as:
* UnSecured - End-user computer or laptop, or server, without a SentinelOne Agent.
When you install Windows Agents with Unprotected Endpoints Discovery, the Agents can become scanners.
Selected scanners from networks that you enable for scanning find connected devices with passive and active scan techniques.
The scanners send the collected data to Unprotected Endpoints Discovery page on the Management.
Unprotected Endpoints Discovery then runs fingerprinting to identify and classify unique devices and to update the Device Inventory Table in the Management Console.
With port scanning, it is important that you understand the legal and ethical considerations and that you document an Unprotected Endpoints Discovery plan and implementation.
See Legal Considerations and Proper Implementation in the Console Help.
* minAgentsInNetworkToScan - To help you determine which networks are corporate, Unprotected Endpoints Discovery looks at the number of secured endpoints (Agents) in a network.
If there are not enough Agents in a network - set by this parameter value - Unprotected Endpoints Discovery considers the network to be non-corporate and will not scan it.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRoguesSettings
```

Returns the result of the /web/api/v2.1/rogues/settings endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneRoguesSettings -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/rogues/settings endpoint limited to the defined AccountIds scope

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

Endpoint : GET /web/api/v2.1/rogues/settings
Required permissions : Rogues.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/UnprotectedEndpoints/Get-SentinelOneRoguesSettings.html)

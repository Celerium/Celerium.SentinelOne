---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: FirewallControl
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/FirewallControl/Get-SentinelOneFirewallControlConfiguration.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneFirewallControlConfiguration
---

# Get-SentinelOneFirewallControlConfiguration

## SYNOPSIS

Get Configuration

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneFirewallControlConfiguration [[-AccountIds] <string[]>] [[-SiteIds] <string[]>]
 [[-GroupIds] <string[]>] [[-Tenant] <bool>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1FirewallControlConfiguration

## DESCRIPTION

The Get-SentinelOneFirewallControlConfiguration cmdlet invokes the GET method of the /web/api/v2.1/firewall-control/configuration endpoint (Get Configuration)

Get the Firewall Control configuration for a given scope.
To filter the results for a scope:
* Global - Make sure "tenant" is "true" and no other scope ID is given.
* Account - Make sure "tenant" is "false" and at least one Account ID is given.
* Site - Make sure "tenant" is "false" and at least one Site ID is given.
The response shows if Firewall Control is enabled for the scope, if Location Awareness is enabled, the higher scope from which this scope inherited the configuration, and whether a lower scope inherits this configuration.
Firewall Control requires Control SKU.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneFirewallControlConfiguration
```

Returns the result of the /web/api/v2.1/firewall-control/configuration endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneFirewallControlConfiguration -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/firewall-control/configuration endpoint limited to the defined AccountIds scope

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

Endpoint : GET /web/api/v2.1/firewall-control/configuration
Required permissions : N/A
Optional permissions : Firewall Control.view, Network Quarantine Control.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/FirewallControl/Get-SentinelOneFirewallControlConfiguration.html)

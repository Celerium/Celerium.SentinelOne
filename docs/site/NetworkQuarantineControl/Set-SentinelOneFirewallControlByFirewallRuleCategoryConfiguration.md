---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: NetworkQuarantineControl
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration
---

# Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration

## SYNOPSIS

Update Configuration

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration [-FirewallRuleCategory] <string>
 [-Data <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1FirewallControlByFirewallRuleCategoryConfiguration

## DESCRIPTION

The Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration cmdlet invokes the PUT method of the /web/api/v2.1/firewall-control/{firewall_rule_category}/configuration endpoint (Update Configuration)

Change the Firewall Control configuration for a given scope.
To get the ID of a scope, run "accounts", "sites", or "groups".
To change the Global configuration, leave the filters empty and set "tenant" to "true".
In the Body, you can set if Firewall Control is enabled for the scope, if Location Awareness is enabled, the higher scope from which this scope inherits the configuration ("Global" or a scope ID), whether the lower scopes inherit this configuration, and whether blocked actions are reported.
Firewall Control requires Control SKU.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration -FirewallRuleCategory 'Example' -WhatIf
```

Shows the PUT request to the /web/api/v2.1/firewall-control/{firewall_rule_category}/configuration endpoint without sending it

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
    Properties: enabled, inheritAllFirewallRules, inheritSettings, inheritedFrom, inherits, locationAware, reportBlocked, selectedTags
- filter (object) - Filter
    Properties: accountIds, groupIds, siteIds, tenant

```yaml
Type: System.Object
DefaultValue: ''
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

### -FirewallRuleCategory

To affect Network Quarantine use network-quarantine

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- firewall_rule_category
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : PUT /web/api/v2.1/firewall-control/{firewall_rule_category}/configuration
Required permissions : N/A
Optional permissions : Firewall Control.modifySettings(preferencesTab), Network Quarantine Control.modifySettings(preferencesTab), Firewall Control.manageRulesAndTags, Network Quarantine Control.manageRulesAndTags


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration.html)

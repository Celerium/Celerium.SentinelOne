---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: NetworkQuarantineControl
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Set-SentinelOneFirewallControlByFirewallRuleCategoryImport.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneFirewallControlByFirewallRuleCategoryImport
---

# Set-SentinelOneFirewallControlByFirewallRuleCategoryImport

## SYNOPSIS

Import Rules

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneFirewallControlByFirewallRuleCategoryImport [-FirewallRuleCategory] <string> [-Raw]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1FirewallControlByFirewallRuleCategoryImport

## DESCRIPTION

The Set-SentinelOneFirewallControlByFirewallRuleCategoryImport cmdlet invokes the POST method of the /web/api/v2.1/firewall-control/{firewall_rule_category}/import endpoint (Import Rules)

Import Firewall Control rules from an exported JSON file to scopes specified by ID (run "accounts", "sites", "groups", or leave the scope empty and set "tenant" to "true").
Firewall Control requires Control SKU, in the target and in the source.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneFirewallControlByFirewallRuleCategoryImport -FirewallRuleCategory 'Example' -WhatIf
```

Shows the POST request to the /web/api/v2.1/firewall-control/{firewall_rule_category}/import endpoint without sending it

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

Endpoint : POST /web/api/v2.1/firewall-control/{firewall_rule_category}/import
The multipart/form-data body of this endpoint is not supported by this function
Required permissions : N/A
Optional permissions : Firewall Control.manageRulesAndTags, Network Quarantine Control.manageRulesAndTags


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Set-SentinelOneFirewallControlByFirewallRuleCategoryImport.html)

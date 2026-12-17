---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: FirewallControl
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/FirewallControl/Set-SentinelOneFirewallControlCopyRules.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneFirewallControlCopyRules
---

# Set-SentinelOneFirewallControlCopyRules

## SYNOPSIS

Copy Rules

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneFirewallControlCopyRules [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1FirewallControlCopyRules

## DESCRIPTION

The Set-SentinelOneFirewallControlCopyRules cmdlet invokes the POST method of the /web/api/v2.1/firewall-control/copy-rules endpoint (Copy Rules)

Copy a set of rules to other scopes.
In the filter of the body, enter the properties to define the source.
In the data field of the body, define the targets by ID.
To get a scope ID, run 'accounts', 'sites', or 'groups'.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneFirewallControlCopyRules -WhatIf
```

Shows the POST request to the /web/api/v2.1/firewall-control/copy-rules endpoint without sending it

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
    Properties: accountIds, actions, application__contains, applications, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, directions, groupIds, ids, locationIds, name, name__contains, osTypes, protocol__contains, protocols, query, scopes, service__contains, siteIds, statuses, tagIds, tagName__contains, ...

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

Endpoint : POST /web/api/v2.1/firewall-control/copy-rules
Required permissions : N/A
Optional permissions : Firewall Control.view, Network Quarantine Control.view, Firewall Control.manageRulesAndTags, Network Quarantine Control.manageRulesAndTags


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/FirewallControl/Set-SentinelOneFirewallControlCopyRules.html)

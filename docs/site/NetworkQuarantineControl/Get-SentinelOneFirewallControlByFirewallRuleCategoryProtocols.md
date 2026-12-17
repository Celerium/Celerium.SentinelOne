---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: NetworkQuarantineControl
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols
---

# Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols

## SYNOPSIS

Get Protocols

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols [-FirewallRuleCategory] <string>
 [-Skip <long>] [-Limit <long>] [-Cursor <string>] [-CountOnly <bool>] [-SkipCount <bool>]
 [-SortBy <string>] [-SortOrder <string>] [-Query <string>] [-DisablePagination <bool>]
 [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1FirewallControlByFirewallRuleCategoryProtocols

## DESCRIPTION

The Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols cmdlet invokes the GET method of the /web/api/v2.1/firewall-control/{firewall_rule_category}/protocols endpoint (Get Protocols)

Get a list of protocols that can be used in Firewall Control rules.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols -FirewallRuleCategory 'Example'
```

Returns the result of the /web/api/v2.1/firewall-control/{firewall_rule_category}/protocols endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols -FirewallRuleCategory 'Example' -Limit 10
```

Returns the result of the /web/api/v2.1/firewall-control/{firewall_rule_category}/protocols endpoint limited to the defined number of items

### EXAMPLE 3

```powershell
Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols -FirewallRuleCategory 'Example' -AllResults
```

Returns every item from the /web/api/v2.1/firewall-control/{firewall_rule_category}/protocols endpoint by following the pagination cursor

## PARAMETERS

### -AllResults

Returns all items from the endpoint by following the pagination cursor

When using this parameter there is no need to use the cursor parameter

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

### -CountOnly

If true, only total number of items will be returned, without any of the actual objects.

Default value: False

```yaml
Type: System.Boolean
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

### -Cursor

Cursor position returned by the last request.
Use to iterate over more than 1000 items.
Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

```yaml
Type: System.String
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

### -DisablePagination

If true, all rules for requested scope will be returned

```yaml
Type: System.Boolean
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

### -Limit

Limit number of returned items (1-1000).
Example: "10".

Default value: 10

```yaml
Type: System.Int64
DefaultValue: 0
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

### -Query

Full text search on protocols

```yaml
Type: System.String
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

### -Skip

Skip first number of items (0-1000).
To iterate over more than 1000 items, use "cursor".
Example: "150".

```yaml
Type: System.Int64
DefaultValue: 0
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

### -SkipCount

If true, total number of items will not be calculated, which speeds up execution time.

```yaml
Type: System.Boolean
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

### -SortBy

The column to sort the results by.
Example: "id".

Allowed values:
'name'

```yaml
Type: System.String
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

### -SortOrder

Sort direction.
Example: "asc".

Allowed values:
'asc', 'desc'

```yaml
Type: System.String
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

Endpoint : GET /web/api/v2.1/firewall-control/{firewall_rule_category}/protocols
Required permissions : N/A
Optional permissions : Firewall Control.view, Network Quarantine Control.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Get-SentinelOneFirewallControlByFirewallRuleCategoryProtocols.html)

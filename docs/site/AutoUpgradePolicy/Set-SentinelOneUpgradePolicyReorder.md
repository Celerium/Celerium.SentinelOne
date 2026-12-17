---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: AutoUpgradePolicy
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyReorder.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneUpgradePolicyReorder
---

# Set-SentinelOneUpgradePolicyReorder

## SYNOPSIS

Reorder Policies

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneUpgradePolicyReorder [-Data] <Object> [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1UpgradePolicyReorder

## DESCRIPTION

The Set-SentinelOneUpgradePolicyReorder cmdlet invokes the PUT method of the /web/api/v2.1/upgrade-policy/reorder endpoint (Reorder Policies)

Reorder policies

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneUpgradePolicyReorder -Data @{ data = @{} } -WhatIf
```

Shows the PUT request to the /web/api/v2.1/upgrade-policy/reorder endpoint without sending it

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
- policies (array) - List of policy IDs and their new order.
Example: {"id":"2ad5fdd3-7f9d-4969-9d52-3560fcb482fb","order":0},{"id":"b448ed4e-545f-442d-ad20-624876e85e84","order"...

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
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

Endpoint : PUT /web/api/v2.1/upgrade-policy/reorder
Required permissions : Auto-Upgrade Policy.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyReorder.html)

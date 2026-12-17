---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Exclusions
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Set-SentinelOneUnifiedExclusionsBulk.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneUnifiedExclusionsBulk
---

# Set-SentinelOneUnifiedExclusionsBulk

## SYNOPSIS

Create Bulk Unified Exclusion

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneUnifiedExclusionsBulk [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1UnifiedExclusionsBulk

## DESCRIPTION

The Set-SentinelOneUnifiedExclusionsBulk cmdlet invokes the POST method of the /web/api/v2.1/unified-exclusions/bulk endpoint (Create Bulk Unified Exclusion)

Create Bulk Exclusions to make your Agents suppress alerts and mitigation for items that you consider to be benign or which you require for interoperability.
IMPORTANT! Every Exclusion is a possible security hole.
Do not create Exclusions unless you are sure this hash, path, certificate signer, file type, or browser is always benign.
Of course, if you can make the Exclusion by its hash or path, that is much more secure than excluding all detections of a specific signer, file type, or browser.
We do not recommend the last types for Exclusions on production endpoints.
These Exclusions might be helpful in a lab or pentester group.
When you create an Exclusion, make sure you set the filter to the smallest possible scope.
For example, if you can exclude security for this item on a group, do not enter values for siteIds or accountIds.
We recommend that you read "Not Recommended Exclusions and Best Practices for Exclusions.
See the Help from the Console for more details.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneUnifiedExclusionsBulk -WhatIf
```

Shows the POST request to the /web/api/v2.1/unified-exclusions/bulk endpoint without sending it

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
- data (any) - Data
- filter (object) - Filter
    Properties: scopeLevel, scopeLevelId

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

Endpoint : POST /web/api/v2.1/unified-exclusions/bulk
Required permissions : Exclusions.create


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Set-SentinelOneUnifiedExclusionsBulk.html)

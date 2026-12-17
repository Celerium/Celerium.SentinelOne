---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: DetectionRules
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneCloudDetectionRulesDisable.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneCloudDetectionRulesDisable
---

# Set-SentinelOneCloudDetectionRulesDisable

## SYNOPSIS

Disable Rules

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneCloudDetectionRulesDisable [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1CloudDetectionRulesDisable

## DESCRIPTION

The Set-SentinelOneCloudDetectionRulesDisable cmdlet invokes the PUT method of the /web/api/v2.1/cloud-detection/rules/disable endpoint (Disable Rules)

Disable Custom Detection Rules based on a filter.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneCloudDetectionRulesDisable -WhatIf
```

Shows the PUT request to the /web/api/v2.1/cloud-detection/rules/disable endpoint without sending it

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
- filter (object) - Filter
    Properties: accountIds, activeResponse, attackSurfaces, categories, createdAt__between, createdAt__gte, createdAt__lte, creator__contains, descriptionSubstring, description__contains, excludeIds, exclusionIds, expirationMode, expired, filterBy, groupIds, hideQuery, ids, labels, mitreTactics, nameSubstring, name__contains, platformRuleIds, query, queryLang, ...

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

Endpoint : PUT /web/api/v2.1/cloud-detection/rules/disable
Required permissions : Custom Rules.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneCloudDetectionRulesDisable.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Tags
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Tags/Set-SentinelOneXdrAssetsTagsRulesPost.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneXdrAssetsTagsRulesPost
---

# Set-SentinelOneXdrAssetsTagsRulesPost

## SYNOPSIS

Create new tag rule

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneXdrAssetsTagsRulesPost [[-AccountIds] <string[]>] [[-SiteIds] <string[]>]
 [[-GroupIds] <string[]>] [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1XdrAssetsTagsRulesPost

## DESCRIPTION

The Set-SentinelOneXdrAssetsTagsRulesPost cmdlet invokes the POST method of the /web/api/v2.1/xdr/assets/tags/rules endpoint (Create new tag rule)

Create new tag rule

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneXdrAssetsTagsRulesPost -WhatIf
```

Shows the POST request to the /web/api/v2.1/xdr/assets/tags/rules endpoint without sending it

## PARAMETERS

### -AccountIds

List of Account IDs to filter by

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
- accountId (string) - The account ID of the tag rule.
- conditions (object)
    Properties: operand, properties
- createdAt (string) - The date and time when the tag rule was created.
- createdByEmail (string) - The email of the user who created the tag rule.
- createdById (string) - The ID of the user who created the tag rule.
- description (string) - The description of the tag rule.
- excludedAssets (array) - The list of excluded asset IDs.
- id (string) - The ID of the tag rule.
- mgmtId (string) - The management ID of the tag rule.
- name (string) - The name of the tag rule.
- scopes (object)
    Properties: scopeIds, scopeType
- siteId (string) - The site ID of the tag rule.
- status (string) - The status of the tag rule (enabled or disabled).
- tags (array) - The list of tags associated with the rule.
- updatedAt (string) - The date and time when the tag rule was last updated.
- updatedByEmail (string) - The email of the user who last updated the tag rule.
- updatedById (string) - The ID of the user who last updated the tag rule.

```yaml
Type: System.Object
DefaultValue: ''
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

### -GroupIds

List of Group IDs to filter by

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

List of Site IDs to filter by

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

Endpoint : POST /web/api/v2.1/xdr/assets/tags/rules
Required permissions : XDR Inventory.create


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Tags/Set-SentinelOneXdrAssetsTagsRulesPost.html)

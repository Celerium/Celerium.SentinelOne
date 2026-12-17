---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: TagManager
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/TagManager/Remove-SentinelOneTagManager.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneTagManager
---

# Remove-SentinelOneTagManager

## SYNOPSIS

Delete tags

## SYNTAX

### __AllParameterSets

```
Remove-SentinelOneTagManager [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1TagManager

## DESCRIPTION

The Remove-SentinelOneTagManager cmdlet invokes the DELETE method of the /web/api/v2.1/tag-manager endpoint (Delete tags)

Delete all tags that match the filters.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneTagManager -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/tag-manager endpoint without sending it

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
    Properties: accountIds, groupIds, includeChildren, includeParents, query, siteIds, tagIds, tagIdsExcluded, tenant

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

Endpoint : DELETE /web/api/v2.1/tag-manager
Required permissions : Tag Management.delete


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/TagManager/Remove-SentinelOneTagManager.html)

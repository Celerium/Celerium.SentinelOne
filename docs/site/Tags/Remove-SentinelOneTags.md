---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Tags
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Tags/Remove-SentinelOneTags.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneTags
---

# Remove-SentinelOneTags

## SYNOPSIS

Delete Tags / Delete Tag by ID

## SYNTAX

### List (Default)

```
Remove-SentinelOneTags [-Data <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ById

```
Remove-SentinelOneTags [-TagId] <string> [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1Tags
  - Remove-S1TagsById
  - Remove-SentinelOneTagsById

## DESCRIPTION

Parameter set [ List ] - The Remove-SentinelOneTags cmdlet invokes the DELETE method of the /web/api/v2.1/tags endpoint (Delete Tags)

Delete tags by given filter.

Parameter set [ ById ] - The Remove-SentinelOneTags cmdlet invokes the DELETE method of the /web/api/v2.1/tags/{tag_id} endpoint (Delete Tag by ID)

Delete tag by ID.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneTags -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/tags endpoint without sending it

### EXAMPLE 2

```powershell
Remove-SentinelOneTags -TagId '1234567890' -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/tags/{tag_id} endpoint without sending it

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
    Properties: accountIds, groupIds, ids, kind, name__contains, onlyParents, query, scope, siteIds, tenant, type

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: List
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

### -TagId

Rule ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- tag_id
ParameterSets:
- Name: ById
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

Endpoint : DELETE /web/api/v2.1/tags
Endpoint : DELETE /web/api/v2.1/tags/{tag_id}
Required permissions : N/A
Optional permissions : Firewall Control.manageRulesAndTags, Network Quarantine Control.manageRulesAndTags, Ranger.manageDeviceTags


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Tags/Remove-SentinelOneTags.html)

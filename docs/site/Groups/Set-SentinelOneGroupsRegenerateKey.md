---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Groups
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Groups/Set-SentinelOneGroupsRegenerateKey.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneGroupsRegenerateKey
---

# Set-SentinelOneGroupsRegenerateKey

## SYNOPSIS

Regenerate Group Token

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneGroupsRegenerateKey [-GroupId] <string> [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1GroupsRegenerateKey

## DESCRIPTION

The Set-SentinelOneGroupsRegenerateKey cmdlet invokes the PUT method of the /web/api/v2.1/groups/{group_id}/regenerate-key endpoint (Regenerate Group Token)

Get a new Group Token for a static Group.
This command requires the Group ID ("groups") and you must have permissions for the Group.
If you run this command on a dynamic Group, it ends in an error.
If you use the API in scripts to add new endpoints with a Group Token rather than a Site Token, be aware that you must update the token value in your scripts.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneGroupsRegenerateKey -GroupId '1234567890' -WhatIf
```

Shows the PUT request to the /web/api/v2.1/groups/{group_id}/regenerate-key endpoint without sending it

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

### -GroupId

Group ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- group_id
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

Endpoint : PUT /web/api/v2.1/groups/{group_id}/regenerate-key
Required permissions : Groups.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Groups/Set-SentinelOneGroupsRegenerateKey.html)

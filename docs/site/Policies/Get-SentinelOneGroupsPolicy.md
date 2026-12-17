---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Policies
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Policies/Get-SentinelOneGroupsPolicy.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneGroupsPolicy
---

# Get-SentinelOneGroupsPolicy

## SYNOPSIS

Group Policy

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneGroupsPolicy [-GroupId] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1GroupsPolicy

## DESCRIPTION

The Get-SentinelOneGroupsPolicy cmdlet invokes the GET method of the /web/api/v2.1/groups/{group_id}/policy endpoint (Group Policy)

Get the policy of the Group given by ID.
To get the ID of a Group, run "groups".
See also: Get Policy.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneGroupsPolicy -GroupId '1234567890'
```

Returns the result of the /web/api/v2.1/groups/{group_id}/policy endpoint

## PARAMETERS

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

Endpoint : GET /web/api/v2.1/groups/{group_id}/policy
Required permissions : Policy.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Policies/Get-SentinelOneGroupsPolicy.html)

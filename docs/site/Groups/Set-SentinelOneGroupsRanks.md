---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Groups
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Groups/Set-SentinelOneGroupsRanks.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneGroupsRanks
---

# Set-SentinelOneGroupsRanks

## SYNOPSIS

Update Ranks

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneGroupsRanks [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1GroupsRanks

## DESCRIPTION

The Set-SentinelOneGroupsRanks cmdlet invokes the PUT method of the /web/api/v2.1/groups/ranks endpoint (Update Ranks)

An Agent can belong to only one Group.
If the Agent matches multiple Dynamic Groups, it goes to the Group with the highest rank.
The "rank" parameter has a minimum of "1".
The lower the integer, the higher priority it has to collect Agents.
Make sure the IDs of the groups in this command are for Dynamic groups.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneGroupsRanks -WhatIf
```

Shows the PUT request to the /web/api/v2.1/groups/ranks endpoint without sending it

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
- accountIds (array) - List of Account IDs to filter by
- data (object) - Data
    Properties: ranks
- filter (object) - Filter
    Properties: accountIds, siteIds
- siteIds (array) - List of Site IDs to filter by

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

Endpoint : PUT /web/api/v2.1/groups/ranks
Required permissions : Groups.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Groups/Set-SentinelOneGroupsRanks.html)

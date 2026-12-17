---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Filters
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Filters/Set-SentinelOneFiltersDv.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneFiltersDv
---

# Set-SentinelOneFiltersDv

## SYNOPSIS

[DEPRECATED] Save Deep Visibility Filter

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneFiltersDv [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1FiltersDv

## DESCRIPTION

The Set-SentinelOneFiltersDv cmdlet invokes the POST method of the /web/api/v2.1/filters/dv endpoint ([DEPRECATED] Save Deep Visibility Filter)

Save a Deep Visibility query with data as a filter, to get notifications of specific events sent to named recipients on a given frequency.
The recipients must be Console users with permissions on the scope of the query.
Notifications are sent through email: you must have an SMTP server configured in the SentinelOne solution (/settings/smtp see Set SMTP Settings).
Deep Visibility requires a Complete SKU.

This endpoint is deprecated by SentinelOne and may be removed in a future API version

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneFiltersDv -WhatIf
```

Shows the POST request to the /web/api/v2.1/filters/dv endpoint without sending it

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
- data (object) - Data
    Properties: filterFields, frequency, name, notifications, recipients
- filter (object) - Filter
    Properties: accountIds, groupIds, scope_level, siteIds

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

Endpoint : POST /web/api/v2.1/filters/dv
Required permissions : Deep Visibility.create


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Filters/Set-SentinelOneFiltersDv.html)

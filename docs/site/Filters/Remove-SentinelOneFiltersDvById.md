---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Filters
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Filters/Remove-SentinelOneFiltersDvById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneFiltersDvById
---

# Remove-SentinelOneFiltersDvById

## SYNOPSIS

[DEPRECATED] Delete Deep Visibility Filter

## SYNTAX

### __AllParameterSets

```
Remove-SentinelOneFiltersDvById [-FilterId] <string> [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1FiltersDvById

## DESCRIPTION

The Remove-SentinelOneFiltersDvById cmdlet invokes the DELETE method of the /web/api/v2.1/filters/dv/{filter_id} endpoint ([DEPRECATED] Delete Deep Visibility Filter)

Delete a saved Deep Visibility query.

This endpoint is deprecated by SentinelOne and may be removed in a future API version

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneFiltersDvById -FilterId '1234567890' -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/filters/dv/{filter_id} endpoint without sending it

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

### -FilterId

Filter ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- filter_id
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

Endpoint : DELETE /web/api/v2.1/filters/dv/{filter_id}
Required permissions : Deep Visibility.delete


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Filters/Remove-SentinelOneFiltersDvById.html)

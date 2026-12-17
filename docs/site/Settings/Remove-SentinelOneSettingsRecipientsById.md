---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Settings
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Settings/Remove-SentinelOneSettingsRecipientsById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneSettingsRecipientsById
---

# Remove-SentinelOneSettingsRecipientsById

## SYNOPSIS

Delete Notification Recipient

## SYNTAX

### __AllParameterSets

```
Remove-SentinelOneSettingsRecipientsById [-RecipientId] <string> [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1SettingsRecipientsById

## DESCRIPTION

The Remove-SentinelOneSettingsRecipientsById cmdlet invokes the DELETE method of the /web/api/v2.1/settings/recipients/{recipient_id} endpoint (Delete Notification Recipient)

Delete a notification recipient by ID.
To get the IDs of recipients, run "recipients" (see Get Notification Recipients).

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneSettingsRecipientsById -RecipientId '1234567890' -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/settings/recipients/{recipient_id} endpoint without sending it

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

### -RecipientId

Recipient ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- recipient_id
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

Endpoint : DELETE /web/api/v2.1/settings/recipients/{recipient_id}
Required permissions : Notifications.delete


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Settings/Remove-SentinelOneSettingsRecipientsById.html)

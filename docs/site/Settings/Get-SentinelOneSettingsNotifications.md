---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Settings
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsNotifications.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSettingsNotifications
---

# Get-SentinelOneSettingsNotifications

## SYNOPSIS

Get Notification Settings

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSettingsNotifications [[-SiteIds] <string[]>] [[-AccountIds] <string[]>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SettingsNotifications

## DESCRIPTION

The Get-SentinelOneSettingsNotifications cmdlet invokes the GET method of the /web/api/v2.1/settings/notifications endpoint (Get Notification Settings)

Get the notification settings for the given Sites (to get the IDs, run "settings") or Accounts ("accounts").
The response shows every possible notification and whether it is active and if so, for email or syslog or both.
It also shows the ID string for each notification, which can be used in other commands.
Note: Each notification also shows "sms" which is deprecated.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSettingsNotifications
```

Returns the result of the /web/api/v2.1/settings/notifications endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneSettingsNotifications -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/settings/notifications endpoint limited to the defined SiteIds scope

## PARAMETERS

### -AccountIds

List of Account IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

List of Site IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/settings/notifications
Required permissions : Notifications.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsNotifications.html)

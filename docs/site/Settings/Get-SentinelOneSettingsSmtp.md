---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Settings
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsSmtp.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSettingsSmtp
---

# Get-SentinelOneSettingsSmtp

## SYNOPSIS

Get SMTP Settings

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSettingsSmtp [[-SiteIds] <string[]>] [[-AccountIds] <string[]>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SettingsSmtp

## DESCRIPTION

The Get-SentinelOneSettingsSmtp cmdlet invokes the GET method of the /web/api/v2.1/settings/smtp endpoint (Get SMTP Settings)

Get the SMTP server configuration of the given Sites (to get the IDs, run "sites") or Accounts ("accounts").
The SMTP integration is required to send notifications by email.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSettingsSmtp
```

Returns the result of the /web/api/v2.1/settings/smtp endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneSettingsSmtp -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/settings/smtp endpoint limited to the defined SiteIds scope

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

Endpoint : GET /web/api/v2.1/settings/smtp
Required permissions : Integrations.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsSmtp.html)

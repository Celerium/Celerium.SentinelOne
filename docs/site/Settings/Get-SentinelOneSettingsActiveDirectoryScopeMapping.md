---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Settings
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsActiveDirectoryScopeMapping.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSettingsActiveDirectoryScopeMapping
---

# Get-SentinelOneSettingsActiveDirectoryScopeMapping

## SYNOPSIS

Get AD FQDNs

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSettingsActiveDirectoryScopeMapping [[-SiteIds] <string[]>]
 [[-AccountIds] <string[]>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SettingsActiveDirectoryScopeMapping

## DESCRIPTION

The Get-SentinelOneSettingsActiveDirectoryScopeMapping cmdlet invokes the GET method of the /web/api/v2.1/settings/active-directory/scope-mapping endpoint (Get AD FQDNs)

Get the map of Active Directory FQDNs to user roles of the given Sites (use "sites" to get IDs) or Accounts ("accounts").

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSettingsActiveDirectoryScopeMapping
```

Returns the result of the /web/api/v2.1/settings/active-directory/scope-mapping endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneSettingsActiveDirectoryScopeMapping -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/settings/active-directory/scope-mapping endpoint limited to the defined SiteIds scope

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

Endpoint : GET /web/api/v2.1/settings/active-directory/scope-mapping
Required permissions : Integrations.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Settings/Get-SentinelOneSettingsActiveDirectoryScopeMapping.html)

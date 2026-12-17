---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: SavedSearches
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/SavedSearches/Get-SentinelOneSdlSavedSearches.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSdlSavedSearches
---

# Get-SentinelOneSdlSavedSearches

## SYNOPSIS

List saved searches

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSdlSavedSearches [[-Type] <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SdlSavedSearches

## DESCRIPTION

The Get-SentinelOneSdlSavedSearches cmdlet invokes the GET method of the /sdl/v2/api/saved-searches endpoint (List saved searches)

Retrieves all saved searches visible to the current user.
Saved searches allow you to persist and quickly access frequently used search queries in Event Search.
Use the 'type' parameter to filter by PRIVATE (user-specific) or SHARED (visible to all users in the scope) searches.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSdlSavedSearches
```

Returns the result of the /sdl/v2/api/saved-searches endpoint

## PARAMETERS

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

### -Type

Filter by search type.
PRIVATE searches are visible only to you, while SHARED searches are visible to all users in your current scope.
Defaults to PRIVATE if not specified.

Default value: PRIVATE

Allowed values:
'PRIVATE', 'SHARED'

```yaml
Type: System.String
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

Endpoint : GET /sdl/v2/api/saved-searches
Required permissions : SDL Search (Previously Skylight).create, SDL Search (Previously Skylight).edit, SDL Search (Previously Skylight).delete


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/SavedSearches/Get-SentinelOneSdlSavedSearches.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: SavedSearches
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/SavedSearches/Set-SentinelOneSdlSavedSearches.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneSdlSavedSearches
---

# Set-SentinelOneSdlSavedSearches

## SYNOPSIS

Create or update saved searches

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneSdlSavedSearches [-Data] <Object> [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1SdlSavedSearches

## DESCRIPTION

The Set-SentinelOneSdlSavedSearches cmdlet invokes the PUT method of the /sdl/v2/api/saved-searches endpoint (Create or update saved searches)

Create or update multiple saved searches in a single request.
This endpoint allows you to save up to 100 searches at once.
When a search with the same name already exists in the target scope, the 'duplicateStrategy' parameter controls the behavior: NEW_ONLY (default) skips duplicates, REPLACE overwrites existing searches, or APPEND_SUFFIX creates new searches with numeric suffixes (e.g., 'My Search (2)').
You can change the active scope using the 'S1-Scope' header to manage SHARED searches in different scopes.

Note: A 'teamToken' query parameter will be automatically added to each search URL if it is not already present.
This token ensures the searches are scoped correctly.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneSdlSavedSearches -Data @{ data = @{} } -WhatIf
```

Shows the PUT request to the /sdl/v2/api/saved-searches endpoint without sending it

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
- duplicateStrategy (string) - How to handle searches with names that already exist in the target scope.
NEW_ONLY (default) skips duplicates and marks them as SKIPPED in the response.
REPL...
- searches (array) - List of saved searches to create or update.
Maximum 100 searches per request.

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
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

Endpoint : PUT /sdl/v2/api/saved-searches
Required permissions : SDL Search (Previously Skylight).create, SDL Search (Previously Skylight).edit, SDL Search (Previously Skylight).delete


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/SavedSearches/Set-SentinelOneSdlSavedSearches.html)

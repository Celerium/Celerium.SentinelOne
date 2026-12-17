---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Locations
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Locations/Get-SentinelOneLocations.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneLocations
---

# Get-SentinelOneLocations

## SYNOPSIS

Get Locations

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneLocations [[-Skip] <long>] [[-Limit] <long>] [[-Cursor] <string>]
 [[-CountOnly] <bool>] [[-SkipCount] <bool>] [[-SortBy] <string>] [[-SortOrder] <string>]
 [[-SiteIds] <string[]>] [[-AccountIds] <string[]>] [[-GroupIds] <string[]>] [[-Ids] <string[]>]
 [[-Scopes] <string[]>] [[-HasFirewallRules] <bool>] [[-NameContains] <string[]>]
 [[-DescriptionContains] <string[]>] [[-CreatorContains] <string[]>]
 [[-ScopeNameContains] <string[]>] [[-HostnameContains] <string[]>]
 [[-IpAddressContains] <string[]>] [[-RegistryKeyContains] <string[]>] [-AllResults] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1Locations

## DESCRIPTION

The Get-SentinelOneLocations cmdlet invokes the GET method of the /web/api/v2.1/locations endpoint (Get Locations)

Get the locations of Agents in a given scope that match the filter.
Agent locations are based on endpoint network parameters (IP, DNS, NIC, Registry Key, or SentinelOne connection set for all true, at least one true, or none true and applied to a Site, Account, or Global).
Agents detect their location settings and apply Firewall Control rules that have Location Aware parameters that match the Agent location.
Agents can be in multiple locations at the same time.
If an Agent that supports Locations does not detect that it is in a defined location, it uses the Firewall rules assigned to the Fallback location.
Use this command with a filter for "hasFirewallRules" to find Locations that do not have matching Firewall Control rules.
The response to this request includes the ID of the location, which you can use in other commands.
Firewall Control and Location Awareness require Control SKU.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneLocations
```

Returns the result of the /web/api/v2.1/locations endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneLocations -SiteIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/locations endpoint limited to the defined SiteIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneLocations -AllResults
```

Returns every item from the /web/api/v2.1/locations endpoint by following the pagination cursor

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
  Position: 8
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AllResults

Returns all items from the endpoint by following the pagination cursor

When using this parameter there is no need to use the cursor parameter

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

### -CountOnly

If true, only total number of items will be returned, without any of the actual objects.

Default value: False

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CreatorContains

Free-text filter by creator of the location (supports multiple values).
Example: "max,mike".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- creator__contains
ParameterSets:
- Name: (All)
  Position: 15
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Cursor

Cursor position returned by the last request.
Use to iterate over more than 1000 items.
Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DescriptionContains

Free-text filter by description (supports multiple values).
Example: "out of office".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- description__contains
ParameterSets:
- Name: (All)
  Position: 14
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GroupIds

List of Group IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 9
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -HasFirewallRules

Filter by locations with/without firewall rules associated to them

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 12
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -HostnameContains

Free-text filter by hostname (supports multiple values).
Example: "sentinelone.com,localhost".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- hostname__contains
ParameterSets:
- Name: (All)
  Position: 17
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Ids

Filter results by location IDs.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 10
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IpAddressContains

Free-text filter by IP address (supports multiple values).
Example: "29.213.22.17".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ipAddress__contains
ParameterSets:
- Name: (All)
  Position: 18
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Limit

Limit number of returned items (1-1000).
Example: "10".

Default value: 10

```yaml
Type: System.Int64
DefaultValue: 0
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

### -NameContains

Free-text filter by location name (supports multiple values).
Example: "office".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- name__contains
ParameterSets:
- Name: (All)
  Position: 13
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

### -RegistryKeyContains

Free-text filter by registry key (supports multiple values).
Example: "system\software,sentinel".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- registryKey__contains
ParameterSets:
- Name: (All)
  Position: 19
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ScopeNameContains

Free-text filter by scope name (supports multiple values).
Example: "my_group,my_site".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- scopeName__contains
ParameterSets:
- Name: (All)
  Position: 16
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Scopes

Filter results by scope.
Example: "account".

Allowed values:
'account', 'site', 'global', 'group'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 11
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
  Position: 7
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Skip

Skip first number of items (0-1000).
To iterate over more than 1000 items, use "cursor".
Example: "150".

```yaml
Type: System.Int64
DefaultValue: 0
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

### -SkipCount

If true, total number of items will not be calculated, which speeds up execution time.

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SortBy

The column to sort the results by.
Example: "id".

Allowed values:
'id', 'scope'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SortOrder

Sort direction.
Example: "asc".

Allowed values:
'asc', 'desc'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 6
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

Endpoint : GET /web/api/v2.1/locations
Required permissions : Locations.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Locations/Get-SentinelOneLocations.html)

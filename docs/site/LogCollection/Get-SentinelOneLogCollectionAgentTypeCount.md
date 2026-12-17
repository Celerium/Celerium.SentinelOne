---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: LogCollection
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Get-SentinelOneLogCollectionAgentTypeCount.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneLogCollectionAgentTypeCount
---

# Get-SentinelOneLogCollectionAgentTypeCount

## SYNOPSIS

Get Agent type count

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneLogCollectionAgentTypeCount [[-AccountIds] <string[]>] [[-SiteIds] <string[]>]
 [[-GroupIds] <string[]>] [[-Tenant] <bool>] [[-IncludeParents] <bool>] [[-IncludeChildren] <bool>]
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1LogCollectionAgentTypeCount

## DESCRIPTION

The Get-SentinelOneLogCollectionAgentTypeCount cmdlet invokes the GET method of the /web/api/v2.1/log-collection/agent-type-count endpoint (Get Agent type count)

Get the total number of log collection rules per agent type

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneLogCollectionAgentTypeCount
```

Returns the result of the /web/api/v2.1/log-collection/agent-type-count endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneLogCollectionAgentTypeCount -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/log-collection/agent-type-count endpoint limited to the defined AccountIds scope

## PARAMETERS

### -AccountIds

List of account IDs to filter by.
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

### -GroupIds

List of group IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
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

### -IncludeChildren

Return filters from children scope levels

Default value: True

```yaml
Type: System.Boolean
DefaultValue: False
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

### -IncludeParents

Return rules from parent scope levels

Default value: True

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

List of site IDs to filter by.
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

### -Tenant

Indicates a tenant scope request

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/log-collection/agent-type-count
Required permissions : Log Collection Rules.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Get-SentinelOneLogCollectionAgentTypeCount.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Identity
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents
---

# Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents

## SYNOPSIS

Get Windows Unified Agents

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents [-FilterInput] <string>
 [[-AccountIds] <string>] [[-SiteIds] <string>] [[-RequestId] <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1IdentityAdserviceWindowsUnifiedAgents

## DESCRIPTION

The Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents cmdlet invokes the GET method of the /web/api/v2.1/identity/adservice/api/getWindowsUnifiedAgents endpoint (Get Windows Unified Agents)

Retrieve Windows unified agents based on filter criteria

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents -FilterInput 'Example'
```

Returns the result of the /web/api/v2.1/identity/adservice/api/getWindowsUnifiedAgents endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents -FilterInput 'Example' -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/identity/adservice/api/getWindowsUnifiedAgents endpoint limited to the defined AccountIds scope

## PARAMETERS

### -AccountIds

List of account IDs separated by comma

```yaml
Type: System.String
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

### -FilterInput

Filter input for agents

```yaml
Type: System.String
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

### -RequestId

Request ID

```yaml
Type: System.String
DefaultValue: ''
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

### -SiteIds

List of site IDs separated by comma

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/identity/adservice/api/getWindowsUnifiedAgents
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents.html)

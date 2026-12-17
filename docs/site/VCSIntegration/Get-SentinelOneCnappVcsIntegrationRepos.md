---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: VCSIntegration
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsIntegrationRepos.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneCnappVcsIntegrationRepos
---

# Get-SentinelOneCnappVcsIntegrationRepos

## SYNOPSIS

List VCS integration repositories

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneCnappVcsIntegrationRepos [-VcsIntegrationId] <string> [-ScopeType <string>]
 [-ScopeIds <string>] [-Limit <string>] [-Cursor <string>] [-Skip <string>] [-AllResults] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1CnappVcsIntegrationRepos

## DESCRIPTION

The Get-SentinelOneCnappVcsIntegrationRepos cmdlet invokes the GET method of the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos endpoint (List VCS integration repositories)

Fetches a list of repositories associated with the VCS integration

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneCnappVcsIntegrationRepos -VcsIntegrationId '1234567890'
```

Returns the result of the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneCnappVcsIntegrationRepos -VcsIntegrationId '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos endpoint limited to the defined number of items

### EXAMPLE 3

```powershell
Get-SentinelOneCnappVcsIntegrationRepos -VcsIntegrationId '1234567890' -AllResults
```

Returns every item from the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos endpoint by following the pagination cursor

## PARAMETERS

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

### -Cursor

Defines the cursor value

```yaml
Type: System.String
DefaultValue: ''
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

### -Limit

Defines the limit value

```yaml
Type: System.String
DefaultValue: ''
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

### -ScopeIds

Defines the scopeIds value

```yaml
Type: System.String
DefaultValue: ''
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

### -ScopeType

Defines the scopeType value

```yaml
Type: System.String
DefaultValue: ''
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

### -Skip

Defines the skip value

```yaml
Type: System.String
DefaultValue: ''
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

### -VcsIntegrationId

Defines the vcsIntegrationId value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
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

Endpoint : GET /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsIntegrationRepos.html)

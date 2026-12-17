---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: VCSIntegration
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsFiltersCount.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneCnappVcsFiltersCount
---

# Get-SentinelOneCnappVcsFiltersCount

## SYNOPSIS

Fetch filter count

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneCnappVcsFiltersCount [-ScopeType] <string> [-ScopeIds] <string> [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1CnappVcsFiltersCount

## DESCRIPTION

The Get-SentinelOneCnappVcsFiltersCount cmdlet invokes the GET method of the /web/api/v2.1/cnapp/vcs/filters/count endpoint (Fetch filter count)

Fetch filter count

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneCnappVcsFiltersCount -ScopeType 'Example' -ScopeIds '1234567890'
```

Returns the result of the /web/api/v2.1/cnapp/vcs/filters/count endpoint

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

### -ScopeIds

Defines the scopeIds value

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 1
  IsRequired: true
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
  Position: 0
  IsRequired: true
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

Endpoint : GET /web/api/v2.1/cnapp/vcs/filters/count
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsFiltersCount.html)

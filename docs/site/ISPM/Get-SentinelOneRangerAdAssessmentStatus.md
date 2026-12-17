---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ISPM
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ISPM/Get-SentinelOneRangerAdAssessmentStatus.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRangerAdAssessmentStatus
---

# Get-SentinelOneRangerAdAssessmentStatus

## SYNOPSIS

Get Assessment Status

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRangerAdAssessmentStatus [[-SiteIds] <string>] [[-AccountIds] <string>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RangerAdAssessmentStatus

## DESCRIPTION

The Get-SentinelOneRangerAdAssessmentStatus cmdlet invokes the GET method of the /web/api/v2.1/ranger-ad/assessment-status endpoint (Get Assessment Status)

Use the below Cloud API to get the status of the AD Assessment status for that account

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRangerAdAssessmentStatus
```

Returns the result of the /web/api/v2.1/ranger-ad/assessment-status endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneRangerAdAssessmentStatus -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/ranger-ad/assessment-status endpoint limited to the defined SiteIds scope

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

List of site IDs separated by comma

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

Endpoint : GET /web/api/v2.1/ranger-ad/assessment-status
Required permissions : AD Exposures.View


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ISPM/Get-SentinelOneRangerAdAssessmentStatus.html)

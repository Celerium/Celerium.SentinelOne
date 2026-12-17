---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Cloud
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Cloud/Get-SentinelOneCloudFunnelOnboarding.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneCloudFunnelOnboarding
---

# Get-SentinelOneCloudFunnelOnboarding

## SYNOPSIS

Get cloud funnel rule

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneCloudFunnelOnboarding [[-AccountId] <string>] [[-SiteId] <string>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1CloudFunnelOnboarding

## DESCRIPTION

The Get-SentinelOneCloudFunnelOnboarding cmdlet invokes the GET method of the /web/api/v2.1/cloud-funnel/onboarding endpoint (Get cloud funnel rule)

Gets cloud funnel onboarding rule details

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneCloudFunnelOnboarding
```

Returns the result of the /web/api/v2.1/cloud-funnel/onboarding endpoint

## PARAMETERS

### -AccountId

Account id.
Example: "225494730938493804".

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

### -SiteId

Site id.
Example: "225494730938493804".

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/cloud-funnel/onboarding
Required permissions : Cloud Funnel.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Cloud/Get-SentinelOneCloudFunnelOnboarding.html)

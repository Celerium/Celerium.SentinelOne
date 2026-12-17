---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Cloud
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Cloud/Set-SentinelOneCloudFunnelOnboarding.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneCloudFunnelOnboarding
---

# Set-SentinelOneCloudFunnelOnboarding

## SYNOPSIS

Post onboarding cloud funnel

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneCloudFunnelOnboarding [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1CloudFunnelOnboarding

## DESCRIPTION

The Set-SentinelOneCloudFunnelOnboarding cmdlet invokes the POST method of the /web/api/v2.1/cloud-funnel/onboarding endpoint (Post onboarding cloud funnel)

Post onboarding cloud funnel rule.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneCloudFunnelOnboarding -WhatIf
```

Shows the POST request to the /web/api/v2.1/cloud-funnel/onboarding endpoint without sending it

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
- data (object) - Data
    Properties: accessKeyId, accountId, bucketUrl, cloudProvider, desiredFields, disableStream, isInheriting, query, roleToAssume, secretAccessKey, siteIds, useAssumeRole

```yaml
Type: System.Object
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

Endpoint : POST /web/api/v2.1/cloud-funnel/onboarding
Required permissions : Cloud Funnel.create, Cloud Funnel.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Cloud/Set-SentinelOneCloudFunnelOnboarding.html)

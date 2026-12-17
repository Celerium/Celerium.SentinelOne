---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Identity
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityAdserviceCloudlinkConfigurations.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneIdentityAdserviceCloudlinkConfigurations
---

# Get-SentinelOneIdentityAdserviceCloudlinkConfigurations

## SYNOPSIS

Get Cloudlink Configurations

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneIdentityAdserviceCloudlinkConfigurations [[-AccountIds] <string>]
 [[-SiteIds] <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1IdentityAdserviceCloudlinkConfigurations

## DESCRIPTION

The Get-SentinelOneIdentityAdserviceCloudlinkConfigurations cmdlet invokes the GET method of the /web/api/v2.1/identity/adservice/api/getCloudlinkConfigurations endpoint (Get Cloudlink Configurations)

Retrieve all Cloudlink configurations

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneIdentityAdserviceCloudlinkConfigurations
```

Returns the result of the /web/api/v2.1/identity/adservice/api/getCloudlinkConfigurations endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneIdentityAdserviceCloudlinkConfigurations -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/identity/adservice/api/getCloudlinkConfigurations endpoint limited to the defined AccountIds scope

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

### -SiteIds

List of site IDs separated by comma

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

Endpoint : GET /web/api/v2.1/identity/adservice/api/getCloudlinkConfigurations
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityAdserviceCloudlinkConfigurations.html)

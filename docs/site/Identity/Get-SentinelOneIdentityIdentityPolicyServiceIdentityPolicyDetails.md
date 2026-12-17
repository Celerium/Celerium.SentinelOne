---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Identity
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails
---

# Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails

## SYNOPSIS

Get Identity Policy Details

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails [-PolicyId] <string>
 [[-AccountIds] <string>] [[-SiteIds] <string>] [[-GroupIds] <string>] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1IdentityIdentityPolicyServiceIdentityPolicyDetails

## DESCRIPTION

The Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails cmdlet invokes the GET method of the /web/api/v2.1/identity/identity-policy-service/api/getIdentityPolicyDetails endpoint (Get Identity Policy Details)

Returns full details for a specific policy by ID.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails -PolicyId '1234567890'
```

Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/getIdentityPolicyDetails endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails -PolicyId '1234567890' -AccountIds '1234567890'
```

Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/getIdentityPolicyDetails endpoint limited to the defined AccountIds scope

## PARAMETERS

### -AccountIds

Account-level scope.
Provide exactly one of: accountIds, siteIds, or groupIds.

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

### -GroupIds

Group-level scope.
Provide exactly one of: accountIds, siteIds, or groupIds.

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

### -PolicyId

UUID of the policy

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

### -SiteIds

Site-level scope.
Provide exactly one of: accountIds, siteIds, or groupIds.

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

Endpoint : GET /web/api/v2.1/identity/identity-policy-service/api/getIdentityPolicyDetails
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersOnboardingValidateToken.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneUsersOnboardingValidateToken
---

# Get-SentinelOneUsersOnboardingValidateToken

## SYNOPSIS

Validate Verification Token

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneUsersOnboardingValidateToken [-Token] <string> [[-ResetPasswordFlow] <bool>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1UsersOnboardingValidateToken

## DESCRIPTION

The Get-SentinelOneUsersOnboardingValidateToken cmdlet invokes the GET method of the /web/api/v2.1/users/onboarding/validate-token endpoint (Validate Verification Token)

When a new user verifies their email, the Management gets a token.
Use this command to validate the token.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneUsersOnboardingValidateToken -Token 'Example'
```

Returns the result of the /web/api/v2.1/users/onboarding/validate-token endpoint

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

### -ResetPasswordFlow

Reset password flow

Default value: False

```yaml
Type: System.Boolean
DefaultValue: False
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

### -Token

Verification token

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

Endpoint : GET /web/api/v2.1/users/onboarding/validate-token
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersOnboardingValidateToken.html)

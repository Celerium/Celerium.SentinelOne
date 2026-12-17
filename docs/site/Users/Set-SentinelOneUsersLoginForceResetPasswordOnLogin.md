---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneUsersLoginForceResetPasswordOnLogin.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneUsersLoginForceResetPasswordOnLogin
---

# Set-SentinelOneUsersLoginForceResetPasswordOnLogin

## SYNOPSIS

Reset password on next login

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneUsersLoginForceResetPasswordOnLogin [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1UsersLoginForceResetPasswordOnLogin

## DESCRIPTION

The Set-SentinelOneUsersLoginForceResetPasswordOnLogin cmdlet invokes the POST method of the /web/api/v2.1/users/login/force-reset-password-on-login endpoint (Reset password on next login)

Force users to reset their password on next login.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneUsersLoginForceResetPasswordOnLogin -WhatIf
```

Shows the POST request to the /web/api/v2.1/users/login/force-reset-password-on-login endpoint without sending it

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
- filter (object) - Filter
    Properties: apiTokenExpiresAt__between, apiTokenExpiresAt__gt, apiTokenExpiresAt__gte, apiTokenExpiresAt__lt, apiTokenExpiresAt__lte, canGenerateApiToken, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, dateJoined, email, emailReadOnly, emailVerified, email__contains, firstLogin, fullName, fullNameReadOnly, fullName__contains, groupsReadOnly, hasValidApiToken, ids, lastActivation__between, lastActivation__gt, ...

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

Endpoint : POST /web/api/v2.1/users/login/force-reset-password-on-login
Required permissions : Users.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneUsersLoginForceResetPasswordOnLogin.html)

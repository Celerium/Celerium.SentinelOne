---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneUsersOnboardingSendVerificationEmail.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneUsersOnboardingSendVerificationEmail
---

# Set-SentinelOneUsersOnboardingSendVerificationEmail

## SYNOPSIS

Send Verification Email

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneUsersOnboardingSendVerificationEmail [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1UsersOnboardingSendVerificationEmail

## DESCRIPTION

The Set-SentinelOneUsersOnboardingSendVerificationEmail cmdlet invokes the POST method of the /web/api/v2.1/users/onboarding/send-verification-email endpoint (Send Verification Email)

Send verification email to users that match the filter.
Warning: Active users will be locked out of the Management Console until they verify (unless set_user_password_methods is on)their email.
If your Management Console has Onboarding enabled, when you create a new user, the user gets an email invitation.
If the user does not respond in time or loses the email, you can send it again.
You can send the email invitation to multiple users.
Your SMTP server must be correctly configured in Settings > SMTP for the Global scope.
Changing the Global SMTP settings requires an Admin role with Global scope or Support.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneUsersOnboardingSendVerificationEmail -WhatIf
```

Shows the POST request to the /web/api/v2.1/users/onboarding/send-verification-email endpoint without sending it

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

Endpoint : POST /web/api/v2.1/users/onboarding/send-verification-email
Required permissions : Users.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneUsersOnboardingSendVerificationEmail.html)

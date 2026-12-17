---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersRsAuthCheck.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneUsersRsAuthCheck
---

# Get-SentinelOneUsersRsAuthCheck

## SYNOPSIS

Check Remote Shell Permissions

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneUsersRsAuthCheck [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1UsersRsAuthCheck

## DESCRIPTION

The Get-SentinelOneUsersRsAuthCheck cmdlet invokes the GET method of the /web/api/v2.1/users/rs-auth-check endpoint (Check Remote Shell Permissions)

See if the logged in user is allowed to use Remote Shell.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneUsersRsAuthCheck
```

Returns the result of the /web/api/v2.1/users/rs-auth-check endpoint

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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/users/rs-auth-check
Required permissions : Endpoints.remoteShell


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersRsAuthCheck.html)

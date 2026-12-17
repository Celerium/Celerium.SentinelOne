---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersSsoSaml2ReAuth.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneUsersSsoSaml2ReAuth
---

# Get-SentinelOneUsersSsoSaml2ReAuth

## SYNOPSIS

Redirect to SSO for re-authentication

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneUsersSsoSaml2ReAuth [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1UsersSsoSaml2ReAuth

## DESCRIPTION

The Get-SentinelOneUsersSsoSaml2ReAuth cmdlet invokes the GET method of the /web/api/v2.1/users/sso-saml2/re-auth endpoint (Redirect to SSO for re-authentication)

Initiates re-authentication with user's identity provider.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneUsersSsoSaml2ReAuth
```

Returns the result of the /web/api/v2.1/users/sso-saml2/re-auth endpoint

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

Endpoint : GET /web/api/v2.1/users/sso-saml2/re-auth
Required permissions : N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsersSsoSaml2ReAuth.html)

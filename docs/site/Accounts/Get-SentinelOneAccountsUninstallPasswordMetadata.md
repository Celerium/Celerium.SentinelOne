---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Accounts
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Accounts/Get-SentinelOneAccountsUninstallPasswordMetadata.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneAccountsUninstallPasswordMetadata
---

# Get-SentinelOneAccountsUninstallPasswordMetadata

## SYNOPSIS

Get Uninstall Password Metadata

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneAccountsUninstallPasswordMetadata [-AccountId] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1AccountsUninstallPasswordMetadata

## DESCRIPTION

The Get-SentinelOneAccountsUninstallPasswordMetadata cmdlet invokes the GET method of the /web/api/v2.1/accounts/{account_id}/uninstall-password/metadata endpoint (Get Uninstall Password Metadata)

Get the uninstall password metadata, such as which user created and revoked it and when.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneAccountsUninstallPasswordMetadata -AccountId '1234567890'
```

Returns the result of the /web/api/v2.1/accounts/{account_id}/uninstall-password/metadata endpoint

## PARAMETERS

### -AccountId

Account ID.
You can get the ID from the Get accounts command.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- account_id
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/accounts/{account_id}/uninstall-password/metadata
Required permissions : Accounts.view

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Accounts/Get-SentinelOneAccountsUninstallPasswordMetadata.html)

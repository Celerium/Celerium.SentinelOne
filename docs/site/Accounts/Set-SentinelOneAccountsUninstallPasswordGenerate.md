---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Accounts
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Accounts/Set-SentinelOneAccountsUninstallPasswordGenerate.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneAccountsUninstallPasswordGenerate
---

# Set-SentinelOneAccountsUninstallPasswordGenerate

## SYNOPSIS

Generate/Regenerate Uninstall Password

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneAccountsUninstallPasswordGenerate [-AccountId] <string> [-Data <Object>] [-Raw]
 [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1AccountsUninstallPasswordGenerate

## DESCRIPTION

The Set-SentinelOneAccountsUninstallPasswordGenerate cmdlet invokes the POST method of the /web/api/v2.1/accounts/{account_id}/uninstall-password/generate endpoint (Generate/Regenerate Uninstall Password)

You can uninstall all Agents of one Account with one command that requires a password.
This command sets a new account-level uninstall password.
To enable this feature, submit a ticket with Support.
Best Practice: After you uninstall the Agents and install again, revoke the passphrase.
Applicable on Windows (versions 4.4+) and Linux (versions 21.7+) Agents.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneAccountsUninstallPasswordGenerate -AccountId '1234567890' -WhatIf
```

Shows the POST request to the /web/api/v2.1/accounts/{account_id}/uninstall-password/generate endpoint without sending it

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
    Properties: expiration

```yaml
Type: System.Object
DefaultValue: ''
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

Endpoint : POST /web/api/v2.1/accounts/{account_id}/uninstall-password/generate
Required permissions : Endpoints.modifyUninstallPassword

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Accounts/Set-SentinelOneAccountsUninstallPasswordGenerate.html)

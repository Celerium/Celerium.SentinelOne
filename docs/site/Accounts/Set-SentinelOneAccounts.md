---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Accounts
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Accounts/Set-SentinelOneAccounts.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneAccounts
---

# Set-SentinelOneAccounts

## SYNOPSIS

Create Account

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneAccounts [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1Accounts

## DESCRIPTION

The Set-SentinelOneAccounts cmdlet invokes the POST method of the /web/api/v2.1/accounts endpoint (Create Account)

Create a new Account.
This command requires Global permissions and an MSSP deployment.
Consult with your SE before you run this command.
An Account is a logical segment with permissions to configure features for specific Sites.
Multiple Accounts can be useful for deployments with multiple Sites for third-parties (such as MSSP).
Each Account has one or more SKUs, that you assign to Sites.
If an Account has the Complete SKU, and you create a new Site in the Account, it will automatically have the Complete SKU.
Best practice: Run "name-available" first, to make sure the name is unique in your deployment.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneAccounts -WhatIf
```

Shows the POST request to the /web/api/v2.1/accounts endpoint without sending it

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
    Properties: accountType, billingMode, expiration, externalId, inherits, irFields, licenses, makeSocDefaultUi, name, policy, promptFields, skus, unlimitedExpiration, usageType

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

Endpoint : POST /web/api/v2.1/accounts
Required permissions : Accounts.create


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Accounts/Set-SentinelOneAccounts.html)

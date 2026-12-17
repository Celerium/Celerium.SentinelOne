---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Internal/Add-SentinelOneAPIKey.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Add-SentinelOneAPIKey
---

# Add-SentinelOneAPIKey

## SYNOPSIS

Sets your API token used to authenticate all API calls

## SYNTAX

### AsPlainText (Default)

```
Add-SentinelOneAPIKey [-ApiKey <string>] [<CommonParameters>]
```

### AsSecureString

```
Add-SentinelOneAPIKey -ApiKeySecureString <securestring> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Add-S1APIKey
  - Set-S1APIKey
  - Set-SentinelOneAPIKey

## DESCRIPTION

The Add-SentinelOneAPIKey cmdlet sets your API token which is used to
authenticate all API calls made to SentinelOne

The token is stored in memory as a SecureString

SentinelOne API tokens can be generated via the SentinelOne web interface
    Settings > Users > Service Users > Actions > Create API Token

Use a service user that only has the minimum read-only permissions and scope
that are required

## EXAMPLES

### EXAMPLE 1

```powershell
Add-SentinelOneAPIKey
```

Prompts to enter in the API token which will be stored as a SecureString

### EXAMPLE 2

```powershell
Add-SentinelOneAPIKey -ApiKey '12345'
```

Converts the string to a SecureString and stores it in the global variable

### EXAMPLE 3

```powershell
'12345' | Add-SentinelOneAPIKey
```

The API token is passed in from the pipeline

### EXAMPLE 4

```powershell
Add-SentinelOneAPIKey -ApiKeySecureString (Read-Host -AsSecureString)
```

Stores an existing SecureString object

## PARAMETERS

### -ApiKey

Plain text API token

If not defined the cmdlet will prompt you to enter the API token which
will be stored as a SecureString

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: AsPlainText
  Position: Named
  IsRequired: false
  ValueFromPipeline: true
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ApiKeySecureString

Input a SecureString object containing the API token

```yaml
Type: System.Security.SecureString
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: AsSecureString
  Position: Named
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

### System.String

{{ Fill in the Description }}

## OUTPUTS

## NOTES

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Internal/Add-SentinelOneAPIKey.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Internal/Get-SentinelOneAPIKey.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneAPIKey
---

# Get-SentinelOneAPIKey

## SYNOPSIS

Gets the SentinelOne API token

## SYNTAX

### Index (Default)

```
Get-SentinelOneAPIKey [-AsPlainText] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1APIKey

## DESCRIPTION

The Get-SentinelOneAPIKey cmdlet gets the SentinelOne API token from
the global variable

By default the token is returned as a SecureString

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneAPIKey
```

Gets the API token and returns it as a SecureString

### EXAMPLE 2

```powershell
Get-SentinelOneAPIKey -AsPlainText
```

Gets the API token and returns it as plain text

## PARAMETERS

### -AsPlainText

Decrypt and return the API token in plain text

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

N/A


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Internal/Get-SentinelOneAPIKey.html)

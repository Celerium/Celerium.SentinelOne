---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Internal/Test-SentinelOneAPIKey.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Test-SentinelOneAPIKey
---

# Test-SentinelOneAPIKey

## SYNOPSIS

Test the SentinelOne API token

## SYNTAX

### Test (Default)

```
Test-SentinelOneAPIKey [[-BaseUri] <string>] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Test-S1APIKey

## DESCRIPTION

The Test-SentinelOneAPIKey cmdlet tests the base URI & API token that
are defined by the Add-SentinelOneBaseURI & Add-SentinelOneAPIKey cmdlets

Helpful when needing to validate general functionality or when using
RMM deployment tools

The test makes a single GET request to the /user endpoint which only
returns the user that owns the API token

## EXAMPLES

### EXAMPLE 1

```powershell
Test-SentinelOneAPIKey
```

Tests the base URI & API token that are defined by the
Add-SentinelOneBaseURI & Add-SentinelOneAPIKey cmdlets

### EXAMPLE 2

```powershell
Test-SentinelOneAPIKey -BaseUri https://myapi.gateway.celerium.org
```

Tests the defined base URI & API token that was defined by
the Add-SentinelOneAPIKey cmdlet

The full test uri in this example is:
    https://myapi.gateway.celerium.org/web/api/v2.1/user

## PARAMETERS

### -BaseUri

Define the base URI for the SentinelOne API connection
using SentinelOne's URI or a custom URI

By default the value used is the one defined by the
Add-SentinelOneBaseURI function

```yaml
Type: System.String
DefaultValue: $SentinelOneModuleBaseUri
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

- [](https://celerium.github.io/Celerium.SentinelOne/site/Internal/Test-SentinelOneAPIKey.html)

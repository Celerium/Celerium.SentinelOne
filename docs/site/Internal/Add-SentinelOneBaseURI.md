---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Internal/Add-SentinelOneBaseURI.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Add-SentinelOneBaseURI
---

# Add-SentinelOneBaseURI

## SYNOPSIS

Sets the base URI for the SentinelOne API connection

## SYNTAX

### CustomUri (Default)

```
Add-SentinelOneBaseURI [-BaseURI] <string> [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Add-S1BaseURI
  - Set-S1BaseURI
  - Set-SentinelOneBaseURI

## DESCRIPTION

The Add-SentinelOneBaseURI cmdlet sets the base URI which is used
to construct the full URI for all API calls

Only the scheme and host of the console URL are kept, the API paths such as
/web/api/v2.1 are added by each function

## EXAMPLES

### EXAMPLE 1

```powershell
Add-SentinelOneBaseURI -BaseURI 'https://usea1-partners.sentinelone.net'
```

The base URI will use https://usea1-partners.sentinelone.net

### EXAMPLE 2

```powershell
'https://usea1-partners.sentinelone.net/web/api/v2.1' | Add-SentinelOneBaseURI
```

The base URI is passed in from the pipeline and only the scheme & host are kept
https://usea1-partners.sentinelone.net

## PARAMETERS

### -BaseURI

Sets the base URI for the SentinelOne API connection

This is the URL of your SentinelOne management console and must use https

Example: https://usea1-partners.sentinelone.net

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
  IsRequired: true
  ValueFromPipeline: true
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

- [](https://celerium.github.io/Celerium.SentinelOne/site/Internal/Add-SentinelOneBaseURI.html)

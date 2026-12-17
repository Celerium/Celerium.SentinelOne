---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Internal
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Internal/Get-SentinelOneBaseURI.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneBaseURI
---

# Get-SentinelOneBaseURI

## SYNOPSIS

Shows the SentinelOne base URI

## SYNTAX

### Index (Default)

```
Get-SentinelOneBaseURI [-AndApiUri] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1BaseURI

## DESCRIPTION

The Get-SentinelOneBaseURI cmdlet shows the SentinelOne base URI from
the global variable

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneBaseURI
```

Shows the SentinelOne base URI value defined in the global variable

### EXAMPLE 2

```powershell
Get-SentinelOneBaseURI -AndApiUri
```

Shows the SentinelOne base URI value with the default API path defined in the global variable

## PARAMETERS

### -AndApiUri

Also include the default API path (/web/api/v2.1)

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

- [](https://celerium.github.io/Celerium.SentinelOne/site/Internal/Get-SentinelOneBaseURI.html)

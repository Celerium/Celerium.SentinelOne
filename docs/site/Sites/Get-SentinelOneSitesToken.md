---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Sites
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Sites/Get-SentinelOneSitesToken.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSitesToken
---

# Get-SentinelOneSitesToken

## SYNOPSIS

Get Site registration token by ID

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSitesToken [-SiteId] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SitesToken

## DESCRIPTION

The Get-SentinelOneSitesToken cmdlet invokes the GET method of the /web/api/v2.1/sites/{site_id}/token endpoint (Get Site registration token by ID)

Get the registration token of the Site of the ID.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSitesToken -SiteId '1234567890'
```

Returns the result of the /web/api/v2.1/sites/{site_id}/token endpoint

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

### -SiteId

Site ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- site_id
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

Endpoint : GET /web/api/v2.1/sites/{site_id}/token
Required permissions : Sites.view

This endpoint can return sensitive data such as secrets, tokens, or credentials.
Protect the output accordingly


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Sites/Get-SentinelOneSitesToken.html)

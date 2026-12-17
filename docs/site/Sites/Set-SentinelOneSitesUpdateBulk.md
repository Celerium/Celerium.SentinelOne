---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Sites
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Sites/Set-SentinelOneSitesUpdateBulk.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneSitesUpdateBulk
---

# Set-SentinelOneSitesUpdateBulk

## SYNOPSIS

Update Sites

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneSitesUpdateBulk [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1SitesUpdateBulk

## DESCRIPTION

The Set-SentinelOneSitesUpdateBulk cmdlet invokes the PUT method of the /web/api/v2.1/sites/update-bulk endpoint (Update Sites)

Change the properties of the Sites given by IDs.
To get the IDs, run 'sites'.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneSitesUpdateBulk -WhatIf
```

Shows the PUT request to the /web/api/v2.1/sites/update-bulk endpoint without sending it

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
    Properties: description, expiration, inheritAccountExpiration, inherits, licenses, siteType, unlimitedExpiration
- filter (object) - Filter
    Properties: accountId, accountIds, accountName__contains, activeLicenses, adminOnly, availableMoveSites, createdAt, description, description__contains, expiration, externalId, features, healthStatus, isDefault, module, name, name__contains, query, registrationToken, siteIds, siteType, sku, state, states, statesNin, ...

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

Endpoint : PUT /web/api/v2.1/sites/update-bulk
Required permissions : Sites.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Sites/Set-SentinelOneSitesUpdateBulk.html)

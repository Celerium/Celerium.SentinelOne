---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: UnprotectedEndpoints
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/UnprotectedEndpoints/Set-SentinelOneRoguesSettings.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneRoguesSettings
---

# Set-SentinelOneRoguesSettings

## SYNOPSIS

Update Unprotected Endpoints Discovery Settings

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneRoguesSettings [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1RoguesSettings

## DESCRIPTION

The Set-SentinelOneRoguesSettings cmdlet invokes the PUT method of the /web/api/v2.1/rogues/settings endpoint (Update Unprotected Endpoints Discovery Settings)

Change the Unprotected Endpoints Discovery Settings.
Best Practice: Get the current settings before you change them.
See: Get Unprotected Endpoints Discovery Settings.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneRoguesSettings -WhatIf
```

Shows the PUT request to the /web/api/v2.1/rogues/settings endpoint without sending it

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
    Properties: accountId, enabled, minAgentsInNetworkToScan, restrictions, specificPorts, useSpecificPorts
- filter (object) - Filter
    Properties: accountIds, siteIds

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

Endpoint : PUT /web/api/v2.1/rogues/settings
Required permissions : Rogues.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/UnprotectedEndpoints/Set-SentinelOneRoguesSettings.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Marketplace
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode
---

# Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode

## SYNOPSIS

Enable Or Disable Application

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode [-ApplicationMode] <string>
 -Data <Object> [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1SingularityMarketplaceApplicationsByApplicationMode

## DESCRIPTION

The Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode cmdlet invokes the POST method of the /web/api/v2.1/singularity-marketplace/applications/{applicationMode} endpoint (Enable Or Disable Application)

Use this command to enable or disable application integrations that match the filter.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode -ApplicationMode 'enable' -Data @{ data = @{} } -WhatIf
```

Shows the POST request to the /web/api/v2.1/singularity-marketplace/applications/{applicationMode} endpoint without sending it

## PARAMETERS

### -ApplicationMode

Defines the applicationMode value

Allowed values:
'enable', 'disable'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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
- filter (object)
    Properties: accountIds, applicationId, groupIds, siteIds, tenant

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: Named
  IsRequired: true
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

Endpoint : POST /web/api/v2.1/singularity-marketplace/applications/{applicationMode}
Required permissions : Singularity Marketplace.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Set-SentinelOneSingularityMarketplaceApplicationsByApplicationMode.html)

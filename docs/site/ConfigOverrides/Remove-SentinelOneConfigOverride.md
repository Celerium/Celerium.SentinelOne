---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ConfigOverrides
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ConfigOverrides/Remove-SentinelOneConfigOverride.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: DELETE
PlatyPS schema version: 2024-05-01
title: Remove-SentinelOneConfigOverride
---

# Remove-SentinelOneConfigOverride

## SYNOPSIS

Delete Config Overrides / Delete Config Override

## SYNTAX

### List (Default)

```
Remove-SentinelOneConfigOverride [-Data <Object>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

### ById

```
Remove-SentinelOneConfigOverride [-OverrideId] <string> [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Remove-S1ConfigOverride
  - Remove-S1ConfigOverrideById
  - Remove-SentinelOneConfigOverrideById

## DESCRIPTION

Parameter set [ List ] - The Remove-SentinelOneConfigOverride cmdlet invokes the DELETE method of the /web/api/v2.1/config-override endpoint (Delete Config Overrides)

Delete overrides value.
To get the required IDs, run "config-override".

Parameter set [ ById ] - The Remove-SentinelOneConfigOverride cmdlet invokes the DELETE method of the /web/api/v2.1/config-override/{override_id} endpoint (Delete Config Override)

Delete an override value.
To get the required ID, run "config-override".

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Remove-SentinelOneConfigOverride -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/config-override endpoint without sending it

### EXAMPLE 2

```powershell
Remove-SentinelOneConfigOverride -OverrideId '1234567890' -WhatIf
```

Shows the DELETE request to the /web/api/v2.1/config-override/{override_id} endpoint without sending it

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
- filter (object) - Filter
    Properties: accountIds, agentIds, agentVersions, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, description__like, groupIds, ids, name__like, osTypes, query, siteIds, tenant, versionOption

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: List
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OverrideId

Config override object ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- override_id
ParameterSets:
- Name: ById
  Position: 0
  IsRequired: true
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: true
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

Endpoint : DELETE /web/api/v2.1/config-override
Endpoint : DELETE /web/api/v2.1/config-override/{override_id}
Required permissions : Policy Override.delete


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ConfigOverrides/Remove-SentinelOneConfigOverride.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Users
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneServiceUsersById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PUT
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneServiceUsersById
---

# Set-SentinelOneServiceUsersById

## SYNOPSIS

Update Service User

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneServiceUsersById [-ServiceUserId] <string> [-Data <Object>] [-Raw] [-WhatIf]
 [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1ServiceUsersById

## DESCRIPTION

The Set-SentinelOneServiceUsersById cmdlet invokes the PUT method of the /web/api/v2.1/service-users/{service_user_id} endpoint (Update Service User)

Change properties of the service user with the given ID.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneServiceUsersById -ServiceUserId '1234567890' -WhatIf
```

Shows the PUT request to the /web/api/v2.1/service-users/{service_user_id} endpoint without sending it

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
    Properties: description, scope, scopeRoles

```yaml
Type: System.Object
DefaultValue: ''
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

### -ServiceUserId

Service User ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- service_user_id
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

Endpoint : PUT /web/api/v2.1/service-users/{service_user_id}
Required permissions : Service Users.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneServiceUsersById.html)

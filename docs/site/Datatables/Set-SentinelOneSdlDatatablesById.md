---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Datatables
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Set-SentinelOneSdlDatatablesById.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: PATCH
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneSdlDatatablesById
---

# Set-SentinelOneSdlDatatablesById

## SYNOPSIS

Update datatable description

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneSdlDatatablesById [-Id] <string> -Data <Object> [-XRequestId <string>]
 [-S1Scope <string>] [-Raw] [-WhatIf] [-Confirm] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1SdlDatatablesById

## DESCRIPTION

The Set-SentinelOneSdlDatatablesById cmdlet invokes the PATCH method of the /sdl/v2/api/datatables/{id} endpoint (Update datatable description)

Updates the description of an existing datatable.
Does not modify content.

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneSdlDatatablesById -Id '1234567890' -Data @{ data = @{} } -WhatIf
```

Shows the PATCH request to the /sdl/v2/api/datatables/{id} endpoint without sending it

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
- description (string) - New description of the datatable.
Maximum length 1000 characters.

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

### -Id

Unique identifier of the datatable.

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

### -S1Scope

Optional scope override, of the form '<accountScopeId>:<siteScopeId>' or just '<accountScopeId>'.
Determines whether the operation applies at global, account, or site scope.

```yaml
Type: System.String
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

### -XRequestId

Optional caller-supplied trace id.
When present, it is used as the request's correlation id and is always included in the logged event attributes for this request.

```yaml
Type: System.String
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

Endpoint : PATCH /sdl/v2/api/datatables/{id}
Required permissions : Datatables.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Set-SentinelOneSdlDatatablesById.html)

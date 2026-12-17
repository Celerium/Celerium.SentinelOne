---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Datatables
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Get-SentinelOneSdlDatatables.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSdlDatatables
---

# Get-SentinelOneSdlDatatables

## SYNOPSIS

List datatables / Get datatable

## SYNTAX

### List (Default)

```
Get-SentinelOneSdlDatatables [-XRequestId <string>] [-S1Scope <string>] [-Raw] [<CommonParameters>]
```

### ById

```
Get-SentinelOneSdlDatatables [-Id] <string> [-XRequestId <string>] [-S1Scope <string>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SdlDatatables
  - Get-S1SdlDatatablesById
  - Get-SentinelOneSdlDatatablesById

## DESCRIPTION

Parameter set [ List ] - The Get-SentinelOneSdlDatatables cmdlet invokes the GET method of the /sdl/v2/api/datatables endpoint (List datatables)

Lists metadata for all datatables visible to the current user and given scope.

Parameter set [ ById ] - The Get-SentinelOneSdlDatatables cmdlet invokes the GET method of the /sdl/v2/api/datatables/{id} endpoint (Get datatable)

Returns the metadata of a lookup table.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSdlDatatables
```

Returns the result of the /sdl/v2/api/datatables endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneSdlDatatables -Id '1234567890'
```

Returns the result of the /sdl/v2/api/datatables/{id} endpoint

## PARAMETERS

### -Id

Unique identifier of the datatable.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -S1Scope

Optional scope override, of the form '<accountScopeId>:<siteScopeId>' or just '<accountScopeId>'.
Determines whether the operation applies at global, account, or site scope.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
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

### -XRequestId

Optional caller-supplied trace id.
When present, it is used as the request's correlation id and is always included in the logged event attributes for this request.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: ById
  Position: Named
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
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

Endpoint : GET /sdl/v2/api/datatables
Endpoint : GET /sdl/v2/api/datatables/{id}
Required permissions : Datatables.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Get-SentinelOneSdlDatatables.html)

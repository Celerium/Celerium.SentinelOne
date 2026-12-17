---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Datatables
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Get-SentinelOneSdlDatatablesAccountQuota.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSdlDatatablesAccountQuota
---

# Get-SentinelOneSdlDatatablesAccountQuota

## SYNOPSIS

Get datatables account quota

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSdlDatatablesAccountQuota [[-XRequestId] <string>] [[-S1Scope] <string>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SdlDatatablesAccountQuota

## DESCRIPTION

The Get-SentinelOneSdlDatatablesAccountQuota cmdlet invokes the GET method of the /sdl/v2/api/datatables:account-quota endpoint (Get datatables account quota)

Returns the account's datatable storage, count quota, and the maximum file upload size.
Results reflects account-level limits rather than per-datatable visibility.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSdlDatatablesAccountQuota
```

Returns the result of the /sdl/v2/api/datatables:account-quota endpoint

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
  Position: 1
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
  Position: 0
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

Endpoint : GET /sdl/v2/api/datatables:account-quota
Required permissions : Datatables.manage


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Get-SentinelOneSdlDatatablesAccountQuota.html)

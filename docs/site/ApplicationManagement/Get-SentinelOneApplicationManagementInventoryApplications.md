---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ApplicationManagement
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementInventoryApplications.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneApplicationManagementInventoryApplications
---

# Get-SentinelOneApplicationManagementInventoryApplications

## SYNOPSIS

Get Endpoint Apps

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneApplicationManagementInventoryApplications [-Ids] <string[]> [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ApplicationManagementInventoryApplications

## DESCRIPTION

The Get-SentinelOneApplicationManagementInventoryApplications cmdlet invokes the GET method of the /web/api/v2.1/application-management/inventory/applications endpoint (Get Endpoint Apps)

Get the installed applications for a specific endpoint.
To get the Agent ID, run "agents".

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneApplicationManagementInventoryApplications -Ids '1234567890'
```

Returns the result of the /web/api/v2.1/application-management/inventory/applications endpoint

## PARAMETERS

### -Ids

Agent ID list.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 0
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/application-management/inventory/applications
Required permissions : Applications Page.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementInventoryApplications.html)

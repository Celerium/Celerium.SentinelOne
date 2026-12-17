---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: NetworkDiscovery
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerJsonExport.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneRangerJsonExport
---

# Get-SentinelOneRangerJsonExport

## SYNOPSIS

Export JSON Raw Data

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneRangerJsonExport [-InventoryId] <string> [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1RangerJsonExport

## DESCRIPTION

The Get-SentinelOneRangerJsonExport cmdlet invokes the GET method of the /web/api/v2.1/ranger/{inventory_id}/json/export endpoint (Export JSON Raw Data)

Export the raw data for one device, by its ID in the Device Inventory Data.
To get the ID, run ranger/table-view (see Get Network Discovery Table).
Use this command to get data for Support.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneRangerJsonExport -InventoryId '1234567890'
```

Returns the result of the /web/api/v2.1/ranger/{inventory_id}/json/export endpoint

## PARAMETERS

### -InventoryId

Inventory ID.
Example: "225494730938493804".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id
- inventory_id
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

Endpoint : GET /web/api/v2.1/ranger/{inventory_id}/json/export
Required permissions : Ranger.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerJsonExport.html)

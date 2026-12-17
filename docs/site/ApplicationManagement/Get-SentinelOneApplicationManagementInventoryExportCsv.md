---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: ApplicationManagement
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementInventoryExportCsv.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneApplicationManagementInventoryExportCsv
---

# Get-SentinelOneApplicationManagementInventoryExportCsv

## SYNOPSIS

Inventory Data Export

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneApplicationManagementInventoryExportCsv [[-SiteIds] <string[]>]
 [[-AccountIds] <string[]>] [[-CsvDelimiter] <string>] [[-EndpointUuidContains] <string[]>]
 [[-OsVersions] <string[]>] [[-Vendors] <string[]>] [[-OsVersionContains] <string[]>]
 [[-EndpointNameContains] <string[]>] [[-NameContains] <string[]>] [[-VendorContains] <string[]>]
 [[-OsArchitectures] <string[]>] [[-GroupIds] <string[]>] [[-OsTypes] <string[]>] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1ApplicationManagementInventoryExportCsv

## DESCRIPTION

The Get-SentinelOneApplicationManagementInventoryExportCsv cmdlet invokes the GET method of the /web/api/v2.1/application-management/inventory/export/csv endpoint (Inventory Data Export)

Export application inventory data to CSV.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneApplicationManagementInventoryExportCsv
```

Returns the result of the /web/api/v2.1/application-management/inventory/export/csv endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneApplicationManagementInventoryExportCsv -SiteIds '1234567890'
```

Returns the result of the /web/api/v2.1/application-management/inventory/export/csv endpoint limited to the defined SiteIds scope

## PARAMETERS

### -AccountIds

Single Account ID to filter by.
Example: "225494730938493804".

```yaml
Type: System.String[]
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

### -CsvDelimiter

"Optionally specify character to be used as CSV delimiter.
Defaults to ",".
Example: ",".

Allowed values:
',', ';'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 2
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EndpointNameContains

Free-text filter by endpoint name (supports multiple values).
Example: "Office,Test".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- endpointName__contains
ParameterSets:
- Name: (All)
  Position: 7
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EndpointUuidContains

Free-text filter by endpoint uuid (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- endpointUuid__contains
ParameterSets:
- Name: (All)
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GroupIds

Single Group ID to filter by.
Example: "225494730938493804".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 11
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -NameContains

Free-text filter by application name (supports multiple values).
Example: "Office,Test".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- name__contains
ParameterSets:
- Name: (All)
  Position: 8
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsArchitectures

Included OS architectures

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 10
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsTypes

Included OS types

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 12
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsVersionContains

Free-text filter by os version (supports multiple values).
Example: "Windows 7 ServicePack1".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- osVersion__contains
ParameterSets:
- Name: (All)
  Position: 6
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsVersions

Included OS versions

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 4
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

### -SiteIds

Single Site ID to filter by.
Example: "225494730938493804".

```yaml
Type: System.String[]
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

### -VendorContains

Free-text filter by vendor (supports multiple values).
Example: "Microsoft,Apple".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- vendor__contains
ParameterSets:
- Name: (All)
  Position: 9
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Vendors

Included vendors.
Example: "Microsoft,Apple".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 5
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

Endpoint : GET /web/api/v2.1/application-management/inventory/export/csv
Required permissions : Applications Page.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementInventoryExportCsv.html)

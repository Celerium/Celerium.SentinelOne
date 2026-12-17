---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Marketplace
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsCatalog.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneSingularityMarketplaceApplicationsCatalog
---

# Get-SentinelOneSingularityMarketplaceApplicationsCatalog

## SYNOPSIS

Get Applications Catalog

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneSingularityMarketplaceApplicationsCatalog [[-Id] <string>]
 [[-CategoryContains] <string>] [[-NameContains] <string>] [[-DescriptionContains] <string>]
 [[-Query] <string>] [[-CategoryIds] <string>] [[-Cursor] <string>] [[-Limit] <string>]
 [[-SortBy] <string>] [[-SortOrder] <string>] [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1SingularityMarketplaceApplicationsCatalog

## DESCRIPTION

The Get-SentinelOneSingularityMarketplaceApplicationsCatalog cmdlet invokes the GET method of the /web/api/v2.1/singularity-marketplace/applications-catalog endpoint (Get Applications Catalog)

Get the Marketplace Application Catalog.

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneSingularityMarketplaceApplicationsCatalog
```

Returns the result of the /web/api/v2.1/singularity-marketplace/applications-catalog endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneSingularityMarketplaceApplicationsCatalog -Limit 10
```

Returns the result of the /web/api/v2.1/singularity-marketplace/applications-catalog endpoint limited to the defined number of items

### EXAMPLE 3

```powershell
Get-SentinelOneSingularityMarketplaceApplicationsCatalog -AllResults
```

Returns every item from the /web/api/v2.1/singularity-marketplace/applications-catalog endpoint by following the pagination cursor

## PARAMETERS

### -AllResults

Returns all items from the endpoint by following the pagination cursor

When using this parameter there is no need to use the cursor parameter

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

### -CategoryContains

Free-text filter by catalog application category (supports multiple values).
Example: "Service Pack 1".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- category__contains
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

### -CategoryIds

Filter results by application catalog category id.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String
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

### -Cursor

Cursor position returned by the last request.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -DescriptionContains

Free-text filter by catalog application description (supports multiple values).
Example: "Service Pack 1".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- description__contains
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

### -Id

Filter results by application catalog id.
Example: "225494730938493804,225494730938493915".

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

### -Limit

Limit number of returned items (1-1000).
Example: "10".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -NameContains

Free-text filter by catalog application name (supports multiple values).
Example: "Service Pack 1".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- name__contains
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

### -Query

Free-text filter to match name, description or category.

```yaml
Type: System.String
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

### -SortBy

The column to sort the results by.
Example: "id".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -SortOrder

Sort direction (asc/desc).
Example: "asc".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/singularity-marketplace/applications-catalog
Required permissions : Singularity Marketplace.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsCatalog.html)

---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Inventory
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsSurfaceNetworkDiscovery.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneXdrAssetsSurfaceNetworkDiscovery
---

# Get-SentinelOneXdrAssetsSurfaceNetworkDiscovery

## SYNOPSIS

Assets

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneXdrAssetsSurfaceNetworkDiscovery [[-TagsKeyContains] <string[]>]
 [[-AssetCriticalityNin] <string[]>] [[-MissingCoverage] <string[]>] [[-AllTagsKeyValue] <string[]>]
 [[-TagsKeyNin] <string[]>] [[-TagsKeyExists] <string[]>] [[-MemoryReadable] <string[]>]
 [[-IpAddressContains] <string[]>] [[-TagsKeyValueContains] <string[]>] [[-TagsKey] <string[]>]
 [[-RiskFactorsNin] <string[]>] [[-TagsKeyNexists] <string[]>] [[-Skip] <long>] [[-Os] <string[]>]
 [[-GroupIds] <string[]>] [[-ImageNameContains] <string[]>] [[-SubnetsContains] <string[]>]
 [[-RangerTagsKey] <string[]>] [[-NetworkNameNin] <string[]>] [[-ActiveCoverageNin] <string[]>]
 [[-AllTagsKeyValueNin] <string[]>] [[-NetworkName] <string[]>] [[-AllTagsKeyNin] <string[]>]
 [[-GatewayIpsContains] <string[]>] [[-ManufacturerNin] <string[]>] [[-Surfaces] <string[]>]
 [[-OsNameVersionNin] <string[]>] [[-MissingCoverageNin] <string[]>] [[-AssetStatusNin] <string[]>]
 [[-SortBy] <string>] [[-DetectedFromSite] <string[]>] [[-EppUnsupportedUnknown] <string[]>]
 [[-Category] <string[]>] [[-DeviceReviewNin] <string[]>] [[-RangerTagKeyValueContains] <string[]>]
 [[-AssetContactEmailNin] <string[]>] [[-AlertSeverity] <string[]>] [[-AccountIds] <string[]>]
 [[-OsNameVersionContains] <string[]>] [[-DomainContains] <string[]>]
 [[-ResourceTypeNin] <string[]>] [[-GatewayMacsContains] <string[]>] [[-OsNin] <string[]>]
 [[-ManufacturerContains] <string[]>] [[-AssetContactEmail] <string[]>] [[-UdpPorts] <string[]>]
 [[-RiskFactors] <string[]>] [[-AssetEnvironment] <string[]>] [[-OsFamily] <string[]>]
 [[-SurfacesNin] <string[]>] [[-RangerTagsKeyNin] <string[]>] [[-IdIn] <string[]>]
 [[-ResourceTypeContains] <string[]>] [[-MemoryReadableNin] <string[]>] [[-TagsKeyValue] <string[]>]
 [[-SortOrder] <string>] [[-RangerTagsKeyValue] <string[]>] [[-CountOnly] <bool>]
 [[-Cursor] <string>] [[-Names] <string[]>] [[-MacAddressesContains] <string[]>]
 [[-DetectedFromSiteNin] <string[]>] [[-NameContains] <string[]>] [[-OsVersion] <string[]>]
 [[-AssetCriticality] <string[]>] [[-FirstSeenDtBetween] <string>] [[-LastUpdateDtBetween] <string>]
 [[-SkipCount] <bool>] [[-DiscoveryMethodsNin] <string[]>] [[-AllTagsKeyNexists] <string[]>]
 [[-Manufacturer] <string[]>] [[-SiteIds] <string[]>] [[-S1UpdatedAtBetween] <string>]
 [[-ResourceType] <string[]>] [[-AssetEnvironmentNin] <string[]>] [[-NamesNin] <string[]>]
 [[-CoreCount] <long[]>] [[-OsVersionNin] <string[]>] [[-SubCategoryNin] <string[]>]
 [[-DiscoveryMethods] <string[]>] [[-InfectionStatus] <string[]>] [[-TcpPorts] <string[]>]
 [[-ActiveCoverage] <string[]>] [[-CountsFor] <string[]>] [[-CoreCountNin] <long[]>]
 [[-CsvFilterId] <long>] [[-RangerTagKeyContains] <string[]>] [[-RangerTagsKeyValueNin] <string[]>]
 [[-ArchitectureNin] <string[]>] [[-SubCategory] <string[]>] [[-OsVersionContains] <string[]>]
 [[-DeviceReview] <string[]>] [[-AllTagsKey] <string[]>] [[-HostnamesContains] <string[]>]
 [[-Limit] <long>] [[-Architecture] <string[]>] [[-IdContains] <string[]>]
 [[-InternalIpsContains] <string[]>] [[-AssetStatus] <string[]>]
 [[-EppUnsupportedUnknownNin] <string[]>] [[-DomainNin] <string[]>] [[-TagsKeyValueNin] <string[]>]
 [[-AllTagsKeyExists] <string[]>] [[-Domain] <string[]>] [[-OsFamilyNin] <string[]>]
 [[-InfectionStatusNin] <string[]>] [[-OsNameVersion] <string[]>] [-AllResults] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1XdrAssetsSurfaceNetworkDiscovery

## DESCRIPTION

The Get-SentinelOneXdrAssetsSurfaceNetworkDiscovery cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/surface/networkDiscovery endpoint (Assets)

Get inventory of Network Discovery surface assets

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneXdrAssetsSurfaceNetworkDiscovery
```

Returns the result of the /web/api/v2.1/xdr/assets/surface/networkDiscovery endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneXdrAssetsSurfaceNetworkDiscovery -AccountIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/xdr/assets/surface/networkDiscovery endpoint limited to the defined AccountIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneXdrAssetsSurfaceNetworkDiscovery -AllResults
```

Returns every item from the /web/api/v2.1/xdr/assets/surface/networkDiscovery endpoint by following the pagination cursor

## PARAMETERS

### -AccountIds

List of Account IDs to filter by

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 37
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ActiveCoverage

The active coverage for the asset

Allowed values:
'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 82
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ActiveCoverageNin

The active coverage for the asset (not in)

Allowed values:
'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- activeCoverage__nin
ParameterSets:
- Name: (All)
  Position: 19
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AlertSeverity

The severity of the alert

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 36
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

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

### -AllTagsKey

User and cloud tag keys

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 92
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AllTagsKeyExists

User and cloud tag keys exists

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- allTagsKey__exists
ParameterSets:
- Name: (All)
  Position: 102
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AllTagsKeyNexists

User and cloud tag keys not exists

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- allTagsKey__nexists
ParameterSets:
- Name: (All)
  Position: 69
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AllTagsKeyNin

User and cloud tag keys (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- allTagsKey__nin
ParameterSets:
- Name: (All)
  Position: 22
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AllTagsKeyValue

User and cloud tags

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AllTagsKeyValueNin

User and cloud tags (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- allTagsKeyValue__nin
ParameterSets:
- Name: (All)
  Position: 20
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Architecture

The architecture of the device

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 95
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ArchitectureNin

The architecture of the device (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- architecture__nin
ParameterSets:
- Name: (All)
  Position: 88
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AssetContactEmail

Asset Contact Email

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 44
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AssetContactEmailNin

Asset Contact Email (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- assetContactEmail__nin
ParameterSets:
- Name: (All)
  Position: 35
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AssetCriticality

The criticality that each asset belongs to

Allowed values:
'critical', 'high', 'medium', 'low', '--'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 64
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AssetCriticalityNin

The criticality that each asset belongs to (not in)

Allowed values:
'critical', 'high', 'medium', 'low', '--'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- assetCriticality__nin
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

### -AssetEnvironment

The environment that the asset exists in - AWS | Azure | GCP | Active Directory

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 47
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AssetEnvironmentNin

The environment that the asset exists in - AWS | Azure | GCP | Active Directory (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- assetEnvironment__nin
ParameterSets:
- Name: (All)
  Position: 74
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AssetStatus

The status of the asset

Allowed values:
'Active', 'Inactive'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 98
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AssetStatusNin

The status of the asset (not in)

Allowed values:
'Active', 'Inactive'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- assetStatus__nin
ParameterSets:
- Name: (All)
  Position: 28
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Category

The category that each resource belongs to

Allowed values:
'All', 'Account', 'AI ML', 'Application Integration', 'Cloud Application', 'Code', 'Container', 'Data Analysis', 'Data Store', 'Developer Tool', 'Device', 'Function', 'Identity', 'Secrets', 'Server', 'Storage', 'Network', 'Governance', 'Workstation'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 32
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CoreCount

The number of cores

```yaml
Type: System.Int64[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 76
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CoreCountNin

The number of cores (not in)

```yaml
Type: System.Int64[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- coreCount__nin
ParameterSets:
- Name: (All)
  Position: 84
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CountOnly

If true, only total number of items will be returned, without any of the actual objects.

Default value: False

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 57
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CountsFor

The columns for which filter count would be returned for

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 83
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CsvFilterId

The ID of the CSV file to filter by

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 85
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
Use to iterate over more than 1000 items.

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 58
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DetectedFromSite

The site from which the device was detected

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 30
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DetectedFromSiteNin

The site from which the device was detected (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- detectedFromSite__nin
ParameterSets:
- Name: (All)
  Position: 61
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DeviceReview

The asset review

Allowed values:
'Not Reviewed', 'Under Analysis', 'Not Trusted', 'Allowed', ''

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 91
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DeviceReviewNin

The asset review (not in)

Allowed values:
'Not Reviewed', 'Under Analysis', 'Not Trusted', 'Allowed', ''

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- deviceReview__nin
ParameterSets:
- Name: (All)
  Position: 33
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DiscoveryMethods

The discovery methods

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 79
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DiscoveryMethodsNin

The discovery methods (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- discoveryMethods__nin
ParameterSets:
- Name: (All)
  Position: 68
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Domain

The domain of the device

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 103
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DomainContains

The domain

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- domain__contains
ParameterSets:
- Name: (All)
  Position: 39
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DomainNin

The domain of the device (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- domain__nin
ParameterSets:
- Name: (All)
  Position: 100
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EppUnsupportedUnknown

The agent supported or unknown state

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 31
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EppUnsupportedUnknownNin

The agent supported or unknown state (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- eppUnsupportedUnknown__nin
ParameterSets:
- Name: (All)
  Position: 99
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -FirstSeenDtBetween

The first seen date

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- firstSeenDt__between
ParameterSets:
- Name: (All)
  Position: 65
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GatewayIpsContains

The gateway IPs

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- gatewayIps__contains
ParameterSets:
- Name: (All)
  Position: 23
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GatewayMacsContains

The gateway MACs

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- gatewayMacs__contains
ParameterSets:
- Name: (All)
  Position: 41
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GroupIds

List of Group IDs to filter by

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 14
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -HostnamesContains

The hostnames

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- hostnames__contains
ParameterSets:
- Name: (All)
  Position: 93
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IdContains

The ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id__contains
ParameterSets:
- Name: (All)
  Position: 96
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IdIn

The ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- id__in
ParameterSets:
- Name: (All)
  Position: 51
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ImageNameContains

Free-text filter by the image name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- imageName__contains
ParameterSets:
- Name: (All)
  Position: 15
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -InfectionStatus

The status alerts of the asset

Allowed values:
'Infected', 'Healthy'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 80
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -InfectionStatusNin

The status alerts of the asset (not in)

Allowed values:
'Infected', 'Healthy'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- infectionStatus__nin
ParameterSets:
- Name: (All)
  Position: 105
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -InternalIpsContains

The internal IPs

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- internalIps__contains
ParameterSets:
- Name: (All)
  Position: 97
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IpAddressContains

The IP addresses

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ipAddress__contains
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

### -LastUpdateDtBetween

The last update date

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastUpdateDt__between
ParameterSets:
- Name: (All)
  Position: 66
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Limit

Limit number of returned items (1-1000)

Default value: 10

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 94
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -MacAddressesContains

The MAC addresses

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- macAddresses__contains
ParameterSets:
- Name: (All)
  Position: 60
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Manufacturer

The manufacturer of the device

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 70
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ManufacturerContains

The manufacturer

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- manufacturer__contains
ParameterSets:
- Name: (All)
  Position: 43
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ManufacturerNin

The manufacturer of the device (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- manufacturer__nin
ParameterSets:
- Name: (All)
  Position: 24
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -MemoryReadable

The memory of the device in human readable format

```yaml
Type: System.String[]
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

### -MemoryReadableNin

The memory of the device in human readable format (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- memoryReadable__nin
ParameterSets:
- Name: (All)
  Position: 53
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -MissingCoverage

The missing coverage for the asset

Allowed values:
'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

```yaml
Type: System.String[]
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

### -MissingCoverageNin

The missing coverage for the asset (not in)

Allowed values:
'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- missingCoverage__nin
ParameterSets:
- Name: (All)
  Position: 27
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -NameContains

The name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- name__contains
ParameterSets:
- Name: (All)
  Position: 62
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Names

Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 59
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -NamesNin

Name (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- names__nin
ParameterSets:
- Name: (All)
  Position: 75
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -NetworkName

The network name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 21
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -NetworkNameNin

The network name (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- networkName__nin
ParameterSets:
- Name: (All)
  Position: 18
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Os

The operating system of the device

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 13
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsFamily

The operating system family of the device

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 48
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsFamilyNin

The operating system family of the device (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- osFamily__nin
ParameterSets:
- Name: (All)
  Position: 104
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsNameVersion

The operating system name and version of the device

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 106
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsNameVersionContains

The OS names and versions

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- osNameVersion__contains
ParameterSets:
- Name: (All)
  Position: 38
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsNameVersionNin

The operating system name and version of the device (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- osNameVersion__nin
ParameterSets:
- Name: (All)
  Position: 26
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsNin

The operating system of the device (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- os__nin
ParameterSets:
- Name: (All)
  Position: 42
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsVersion

The operating system version of the device

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 63
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsVersionContains

The OS versions

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- osVersion__contains
ParameterSets:
- Name: (All)
  Position: 90
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OsVersionNin

The operating system version of the device (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- osVersion__nin
ParameterSets:
- Name: (All)
  Position: 77
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RangerTagKeyContains

Free-text filter by Ranger tag key (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- rangerTagKey__contains
ParameterSets:
- Name: (All)
  Position: 86
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RangerTagKeyValueContains

Free-text filter by Ranger tag key value (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- rangerTagKeyValue__contains
ParameterSets:
- Name: (All)
  Position: 34
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RangerTagsKey

The ranger tags key

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 17
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RangerTagsKeyNin

The ranger tags key (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- rangerTagsKey__nin
ParameterSets:
- Name: (All)
  Position: 50
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RangerTagsKeyValue

The ranger tags key value

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 56
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RangerTagsKeyValueNin

The ranger tags key value (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- rangerTagsKeyValue__nin
ParameterSets:
- Name: (All)
  Position: 87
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

### -ResourceType

The canonical name for the resource type

Allowed values: 673 values are accepted, use tab completion to view them

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 73
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ResourceTypeContains

The Asset Type

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- resourceType__contains
ParameterSets:
- Name: (All)
  Position: 52
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ResourceTypeNin

The canonical name for the resource type (not in)

Allowed values: 673 values are accepted, use tab completion to view them

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- resourceType__nin
ParameterSets:
- Name: (All)
  Position: 40
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RiskFactors

The risk factors associated with the asset

Allowed values:
'Unresolved Alerts', 'High Value'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 46
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -RiskFactorsNin

The risk factors associated with the asset (not in)

Allowed values:
'Unresolved Alerts', 'High Value'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- riskFactors__nin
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

### -S1UpdatedAtBetween

The Last Seen date and time for the asset

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- s1UpdatedAt__between
ParameterSets:
- Name: (All)
  Position: 72
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SiteIds

List of Site IDs to filter by

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 71
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Skip

Skip first number of items (0-1000).
To iterate over more than 1000 items, use "cursor".

```yaml
Type: System.Int64
DefaultValue: 0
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

### -SkipCount

If true, total number of items will not be calculated, which speeds up execution time.

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 67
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

Allowed values: 98 values are accepted, use tab completion to view them

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 29
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SortOrder

Sort direction

Allowed values:
'asc', 'desc'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 55
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SubCategory

The sub-category that each resource belongs to

Allowed values: 98 values are accepted, use tab completion to view them

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 89
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SubCategoryNin

The sub-category that each resource belongs to (not in)

Allowed values: 98 values are accepted, use tab completion to view them

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- subCategory__nin
ParameterSets:
- Name: (All)
  Position: 78
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SubnetsContains

The subnets

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- subnets__contains
ParameterSets:
- Name: (All)
  Position: 16
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Surfaces

The Surface that each asset belongs to

Allowed values:
'Cloud', 'Identity', 'Network', 'Endpoint', 'Network Discovery'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 25
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SurfacesNin

The Surface that each asset belongs to (not in)

Allowed values:
'Cloud', 'Identity', 'Network', 'Endpoint', 'Network Discovery'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- surfaces__nin
ParameterSets:
- Name: (All)
  Position: 49
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -TagsKey

Tag Keys

```yaml
Type: System.String[]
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

### -TagsKeyContains

Free-text filter by tag key (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- tagsKey__contains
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

### -TagsKeyExists

Tag Keys exists

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- tagsKey__exists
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

### -TagsKeyNexists

Tag Keys not exists

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- tagsKey__nexists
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

### -TagsKeyNin

Tag Keys (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- tagsKey__nin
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

### -TagsKeyValue

Tags

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 54
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -TagsKeyValueContains

Free-text filter by tag key value (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- tagsKeyValue__contains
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

### -TagsKeyValueNin

Tags (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- tagsKeyValue__nin
ParameterSets:
- Name: (All)
  Position: 101
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -TcpPorts

The TCP ports

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 81
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -UdpPorts

The UDP ports

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 45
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

Endpoint : GET /web/api/v2.1/xdr/assets/surface/networkDiscovery
Required permissions : XDR Inventory.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsSurfaceNetworkDiscovery.html)

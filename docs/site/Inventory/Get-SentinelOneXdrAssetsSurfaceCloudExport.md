---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Inventory
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsSurfaceCloudExport.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneXdrAssetsSurfaceCloudExport
---

# Get-SentinelOneXdrAssetsSurfaceCloudExport

## SYNOPSIS

Export assets to CSV or JSON

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneXdrAssetsSurfaceCloudExport [-ExportFormat] <string> [[-TagsKeyContains] <string[]>]
 [[-AssetCriticalityNin] <string[]>] [[-InfectionStatusNin] <string[]>] [[-StateNin] <string[]>]
 [[-MissingCoverage] <string[]>] [[-AllTagsKeyValue] <string[]>]
 [[-CloudProviderAccountNameNin] <string[]>] [[-K8sRunningOnNodesContains] <string[]>]
 [[-TagsKeyNin] <string[]>] [[-CloudResourceIdContains] <string[]>]
 [[-CloudProviderSubscriptionIdContains] <string[]>] [[-TagsKeyExists] <string[]>]
 [[-ScanStatusNin] <string[]>] [[-Region] <string[]>] [[-MemoryReadable] <string[]>]
 [[-EncryptionTypeNin] <string[]>] [[-IpAddressContains] <string[]>]
 [[-TagsKeyValueContains] <string[]>] [[-CloudTagsKeyNin] <string[]>]
 [[-K8sRunningOnNodes] <string[]>] [[-TagsKey] <string[]>] [[-State] <string[]>]
 [[-K8sPolicyTypeContains] <string[]>] [[-TagsKeyNexists] <string[]>] [[-RiskFactorsNin] <string[]>]
 [[-Skip] <long>] [[-Os] <string[]>] [[-CloudProviderAccountIdContains] <string[]>]
 [[-ImageNameContains] <string[]>] [[-GroupIds] <string[]>] [[-SubnetsContains] <string[]>]
 [[-K8sServiceTypeContains] <string[]>] [[-InstanceRoleContains] <string[]>]
 [[-ThreatDetectionStatusNin] <string[]>] [[-ActiveCoverageNin] <string[]>]
 [[-CloudProviderProjectIdContains] <string[]>] [[-RegionNin] <string[]>]
 [[-AllTagsKeyValueNin] <string[]>] [[-AllTagsKeyNin] <string[]>] [[-GatewayIpsContains] <string[]>]
 [[-CloudTagsKeyValueNin] <string[]>] [[-Surfaces] <string[]>] [[-ObjectCountNin] <long[]>]
 [[-OsNameVersionNin] <string[]>] [[-K8sResourceIdContains] <string[]>]
 [[-MissingCoverageNin] <string[]>] [[-AssetStatusNin] <string[]>] [[-SortBy] <string>]
 [[-StateContains] <string[]>] [[-RegionContains] <string[]>] [[-DeviceReviewNin] <string[]>]
 [[-ThreatDetectionPolicyStatus] <string[]>] [[-CloudProviderAccountName] <string[]>]
 [[-AssetContactEmailNin] <string[]>] [[-K8sNodeContains] <string[]>] [[-AlertSeverity] <string[]>]
 [[-AccountIds] <string[]>] [[-CloudTagsKeyValue] <string[]>] [[-K8sNodeNin] <string[]>]
 [[-OsNameVersionContains] <string[]>] [[-DomainContains] <string[]>]
 [[-ResourceTypeNin] <string[]>] [[-GatewayMacsContains] <string[]>] [[-OsNin] <string[]>]
 [[-K8sClusterNin] <string[]>] [[-K8sNamespaceContains] <string[]>] [[-K8sResourceId] <string[]>]
 [[-AssetContactEmail] <string[]>] [[-RiskFactors] <string[]>]
 [[-K8sLabelsUnifiedKeyContains] <string[]>] [[-AssetEnvironment] <string[]>]
 [[-ObjectCount] <long[]>] [[-OsFamily] <string[]>] [[-SurfacesNin] <string[]>]
 [[-EncryptionType] <string[]>] [[-IdIn] <string[]>] [[-CloudTagsKeyValueContains] <string[]>]
 [[-ResourceTypeContains] <string[]>] [[-MemoryReadableNin] <string[]>]
 [[-K8sLabelsUnifiedKeyValueContains] <string[]>] [[-TagsKeyValue] <string[]>]
 [[-SortOrder] <string>] [[-K8sClusterContains] <string[]>]
 [[-CloudProviderOrganizationUnitContains] <string[]>]
 [[-CloudProviderOrganizationContains] <string[]>] [[-CountOnly] <bool>]
 [[-K8sUpdateStrategyContains] <string[]>] [[-Cursor] <string>] [[-Names] <string[]>]
 [[-K8sCluster] <string[]>] [[-MacAddressesContains] <string[]>]
 [[-InstanceTypeContains] <string[]>] [[-NameContains] <string[]>]
 [[-K8sAnnotationsUnifiedKeyContains] <string[]>] [[-OsVersion] <string[]>]
 [[-ThreatDetectionStatusContains] <string[]>] [[-AssetCriticality] <string[]>]
 [[-CloudProviderAccountIdNin] <string[]>] [[-SkipCount] <bool>] [[-K8sNode] <string[]>]
 [[-K8sClusterId] <string[]>] [[-AllTagsKeyNexists] <string[]>]
 [[-VirtualNetworkIdContains] <string[]>] [[-InstanceIdContains] <string[]>] [[-SiteIds] <string[]>]
 [[-S1UpdatedAtBetween] <string>] [[-ResourceType] <string[]>] [[-AssetEnvironmentNin] <string[]>]
 [[-K8sVersionNin] <string[]>] [[-NamesNin] <string[]>]
 [[-K8sDeploymentStrategyContains] <string[]>] [[-CloudTagsKey] <string[]>] [[-CoreCount] <long[]>]
 [[-OsVersionNin] <string[]>] [[-SubCategoryNin] <string[]>] [[-K8sVersion] <string[]>]
 [[-InfectionStatus] <string[]>] [[-ActiveCoverage] <string[]>] [[-CountsFor] <string[]>]
 [[-CoreCountNin] <long[]>] [[-CsvFilterId] <long>] [[-NetworkSecurityGroupsContains] <string[]>]
 [[-ThreatDetectionStatus] <string[]>] [[-ArchitectureNin] <string[]>] [[-K8sNamespace] <string[]>]
 [[-K8sType] <string[]>] [[-CloudProviderAccountId] <string[]>] [[-IsRogues] <bool[]>]
 [[-SubCategory] <string[]>] [[-ImageIdContains] <string[]>] [[-OsVersionContains] <string[]>]
 [[-DeviceReview] <string[]>] [[-AllTagsKey] <string[]>] [[-HostnamesContains] <string[]>]
 [[-Limit] <long>] [[-K8sTypeNin] <string[]>] [[-K8sServiceNameContains] <string[]>]
 [[-K8sAnnotationsUnifiedKeyValueContains] <string[]>] [[-ScanStatusContains] <string[]>]
 [[-Architecture] <string[]>] [[-IdContains] <string[]>]
 [[-CloudProviderAccountNameContains] <string[]>] [[-InternalIpsContains] <string[]>]
 [[-SubnetIdContains] <string[]>] [[-AssetStatus] <string[]>] [[-DomainNin] <string[]>]
 [[-K8sClusterIdContains] <string[]>] [[-CloudTagsKeyContains] <string[]>]
 [[-TagsKeyValueNin] <string[]>] [[-AllTagsKeyExists] <string[]>] [[-Domain] <string[]>]
 [[-OsFamilyNin] <string[]>] [[-ScanStatus] <string[]>] [[-OsNameVersion] <string[]>] [-AllResults]
 [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1XdrAssetsSurfaceCloudExport

## DESCRIPTION

The Get-SentinelOneXdrAssetsSurfaceCloudExport cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/surface/cloud/export endpoint (Export assets to CSV or JSON)

Returns the results for given inventory filter in a CSV or JSON format

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneXdrAssetsSurfaceCloudExport -ExportFormat 'csv'
```

Returns the result of the /web/api/v2.1/xdr/assets/surface/cloud/export endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneXdrAssetsSurfaceCloudExport -ExportFormat 'csv' -AccountIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/xdr/assets/surface/cloud/export endpoint limited to the defined AccountIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneXdrAssetsSurfaceCloudExport -ExportFormat 'csv' -AllResults
```

Returns every item from the /web/api/v2.1/xdr/assets/surface/cloud/export endpoint by following the pagination cursor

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
  Position: 57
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
  Position: 118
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
  Position: 35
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
  Position: 56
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
  Position: 133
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
  Position: 150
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
  Position: 102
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
  Position: 39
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
  Position: 6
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
  Position: 38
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
  Position: 140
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
  Position: 124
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
  Position: 68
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
  Position: 54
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
  Position: 97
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
  Position: 2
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
  Position: 71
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
  Position: 108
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
  Position: 145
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
  Position: 47
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudProviderAccountId

The cloud provider account id

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 127
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudProviderAccountIdContains

The cloud provider account ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudProviderAccountId__contains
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

### -CloudProviderAccountIdNin

The cloud provider account id (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudProviderAccountId__nin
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

### -CloudProviderAccountName

The cloud provider account name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -CloudProviderAccountNameContains

The cloud provider account name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudProviderAccountName__contains
ParameterSets:
- Name: (All)
  Position: 142
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudProviderAccountNameNin

The cloud provider account name (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudProviderAccountName__nin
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

### -CloudProviderOrganizationContains

The cloud provider organization

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudProviderOrganization__contains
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

### -CloudProviderOrganizationUnitContains

The cloud provider organization unit

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudProviderOrganizationUnit__contains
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

### -CloudProviderProjectIdContains

The cloud provider project ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudProviderProjectId__contains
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

### -CloudProviderSubscriptionIdContains

The cloud provider subscription ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudProviderSubscriptionId__contains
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

### -CloudResourceIdContains

The cloud resource ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudResourceId__contains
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

### -CloudTagsKey

The cloud tags key

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 112
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudTagsKeyContains

Free-text filter by cloud tag key (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudTagsKey__contains
ParameterSets:
- Name: (All)
  Position: 148
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CloudTagsKeyNin

The cloud tags key (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudTagsKey__nin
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

### -CloudTagsKeyValue

The cloud tags key value

```yaml
Type: System.String[]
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

### -CloudTagsKeyValueContains

Free-text filter by cloud tag key value (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudTagsKeyValue__contains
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

### -CloudTagsKeyValueNin

The cloud tags key value (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudTagsKeyValue__nin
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

### -CoreCount

The number of cores

```yaml
Type: System.Int64[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 113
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
  Position: 120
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
  Position: 86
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
  Position: 119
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
  Position: 121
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
  Position: 88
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
  Position: 132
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
  Position: 51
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
  Position: 151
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
  Position: 61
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
  Position: 146
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EncryptionType

The encryption type

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -EncryptionTypeNin

The encryption type (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- encryptionType__nin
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

### -ExportFormat

Export format

Allowed values:
'csv', 'json'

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
  Position: 40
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
  Position: 63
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
  Position: 30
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
  Position: 134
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
  Position: 141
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
  Position: 76
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ImageIdContains

The image ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- imageId__contains
ParameterSets:
- Name: (All)
  Position: 130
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
  Position: 29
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
  Position: 117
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
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -InstanceIdContains

The instance ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- instanceId__contains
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

### -InstanceRoleContains

The instance role

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- instanceRole__contains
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

### -InstanceTypeContains

The instance type

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- instanceType__contains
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
  Position: 143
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
  Position: 17
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IsRogues

Whether the instance is a rogue or not

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 128
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sAnnotationsUnifiedKeyContains

Free-text filter by Kubernetes Annotations key (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sAnnotationsUnifiedKey__contains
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

### -K8sAnnotationsUnifiedKeyValueContains

Free-text filter by Kubernetes Annotations key value (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sAnnotationsUnifiedKeyValue__contains
ParameterSets:
- Name: (All)
  Position: 138
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sCluster

The Kubernetes Cluster

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -K8sClusterContains

The Kubernetes cluster

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sCluster__contains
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

### -K8sClusterId

The Kubernetes Cluster ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -K8sClusterIdContains

Kubernetes Cluster ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sClusterId__contains
ParameterSets:
- Name: (All)
  Position: 147
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sClusterNin

The Kubernetes Cluster (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sCluster__nin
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

### -K8sDeploymentStrategyContains

Deployment Strategy

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sDeploymentStrategy__contains
ParameterSets:
- Name: (All)
  Position: 111
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sLabelsUnifiedKeyContains

Free-text filter by Kubernetes Labels key (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sLabelsUnifiedKey__contains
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

### -K8sLabelsUnifiedKeyValueContains

Free-text filter by Kubernetes Labels key value (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sLabelsUnifiedKeyValue__contains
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

### -K8sNamespace

The Kubernetes Namespace Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 125
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sNamespaceContains

Namespace Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sNamespace__contains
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

### -K8sNode

The Kubernetes Node

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -K8sNodeContains

The Kubernetes node

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sNode__contains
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

### -K8sNodeNin

The Kubernetes Node (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sNode__nin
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

### -K8sPolicyTypeContains

Policy Type

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sPolicyType__contains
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

### -K8sResourceId

The Kubernetes Resource ID

```yaml
Type: System.String[]
DefaultValue: ''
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

### -K8sResourceIdContains

Kubernetes Resource ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sResourceId__contains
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

### -K8sRunningOnNodes

Running on Nodes

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -K8sRunningOnNodesContains

Running on nodes

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sRunningOnNodes__contains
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

### -K8sServiceNameContains

Service Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sServiceName__contains
ParameterSets:
- Name: (All)
  Position: 137
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sServiceTypeContains

Service Type

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sServiceType__contains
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

### -K8sType

The Kubernetes Type

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 126
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sTypeNin

The Kubernetes Type (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sType__nin
ParameterSets:
- Name: (All)
  Position: 136
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sUpdateStrategyContains

Update Strategy

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sUpdateStrategy__contains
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

### -K8sVersion

The Kubernetes Version

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 116
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -K8sVersionNin

The Kubernetes Version (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sVersion__nin
ParameterSets:
- Name: (All)
  Position: 109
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
  Position: 135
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
  Position: 91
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
  Position: 15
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
  Position: 79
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
  Position: 5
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
  Position: 46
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
  Position: 93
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
  Position: 89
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
  Position: 110
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -NetworkSecurityGroupsContains

The network security group

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- networkSecurityGroups__contains
ParameterSets:
- Name: (All)
  Position: 122
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ObjectCount

The number of objects in the bucket

```yaml
Type: System.Int64[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -ObjectCountNin

The number of objects in the bucket (not in)

```yaml
Type: System.Int64[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- objectCount__nin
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

### -Os

The operating system of the device

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -OsFamily

The operating system family of the device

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
  Position: 152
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
  Position: 154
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
  Position: 60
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
  Position: 44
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
  Position: 64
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
  Position: 95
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
  Position: 131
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
  Position: 114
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

### -Region

The region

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

### -RegionContains

The geographical area where cloud resources are hosted

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- region__contains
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

### -RegionNin

The region (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- region__nin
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
  Position: 107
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
  Position: 78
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
  Position: 62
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
  Position: 69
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
  Position: 25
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
  Position: 106
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ScanStatus

The CDS malware scan status

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 153
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ScanStatusContains

The CDS malware scan status

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- scanStatus__contains
ParameterSets:
- Name: (All)
  Position: 139
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ScanStatusNin

The CDS malware scan status (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- scanStatus__nin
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

### -SiteIds

List of Site IDs to filter by

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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
  Position: 26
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
  Position: 99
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

Allowed values: 66 values are accepted, use tab completion to view them

```yaml
Type: System.String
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
  Position: 82
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -State

The state of the instance

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -StateContains

The state

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- state__contains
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

### -StateNin

The state of the instance (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- state__nin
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
  Position: 129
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
  Position: 115
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SubnetIdContains

The subnet ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- subnetId__contains
ParameterSets:
- Name: (All)
  Position: 144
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
  Position: 31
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
  Position: 42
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
  Position: 74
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
  Position: 21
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
  Position: 1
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
  Position: 12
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
  Position: 24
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
  Position: 9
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
  Position: 81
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
  Position: 18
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
  Position: 149
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ThreatDetectionPolicyStatus

Threat Detection Policy

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -ThreatDetectionStatus

Threat Detection Status

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 123
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ThreatDetectionStatusContains

The threat detection status

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- threatDetectionStatus__contains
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

### -ThreatDetectionStatusNin

Threat Detection Status (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- threatDetectionStatus__nin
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

### -VirtualNetworkIdContains

The virtual network ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- virtualNetworkId__contains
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/xdr/assets/surface/cloud/export
Required permissions : XDR Inventory.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsSurfaceCloudExport.html)

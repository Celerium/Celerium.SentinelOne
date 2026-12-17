---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Inventory
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsWorkstationExport.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneXdrAssetsWorkstationExport
---

# Get-SentinelOneXdrAssetsWorkstationExport

## SYNOPSIS

Export assets to CSV or JSON

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneXdrAssetsWorkstationExport [-ExportFormat] <string> [[-TagsKeyContains] <string[]>]
 [[-AgentOperationalStateNin] <string[]>] [[-AssetCriticalityNin] <string[]>]
 [[-LegacyIdentityPolicyName] <string[]>] [[-MissingCoverage] <string[]>]
 [[-AllTagsKeyValue] <string[]>] [[-AgentConsoleMigrationStatusNin] <string[]>]
 [[-TagsKeyNin] <string[]>] [[-AgentDiskMetricsFreePercentageBetween] <string>]
 [[-TagsKeyExists] <string[]>] [[-CpuContains] <string[]>] [[-MemoryReadable] <string[]>]
 [[-IpAddressContains] <string[]>] [[-TagsKeyValueContains] <string[]>] [[-TagsKey] <string[]>]
 [[-AgentVssProtectionStatusNin] <string[]>] [[-RiskFactorsNin] <string[]>]
 [[-TagsKeyNexists] <string[]>] [[-Skip] <long>] [[-IdentityAdMachineContains] <string[]>]
 [[-IsAdConnector] <bool[]>] [[-AgentLocationNin] <string[]>] [[-ImageNameContains] <string[]>]
 [[-AgentMissingPermissions] <string[]>] [[-Os] <string[]>] [[-GroupIds] <string[]>]
 [[-AgentDvConnectivityLastUpdatedDtBetween] <string>] [[-SubnetsContains] <string[]>]
 [[-RangerTagsKey] <string[]>] [[-NetworkNameNin] <string[]>] [[-AgentDvConnectivity] <string[]>]
 [[-ActiveCoverageNin] <string[]>] [[-AgentConsoleConnectivity] <bool[]>]
 [[-AgentIdrConnectivity] <bool[]>] [[-AllTagsKeyValueNin] <string[]>] [[-NetworkName] <string[]>]
 [[-AgentConfigurableNetworkQuarantineNin] <bool[]>] [[-AllTagsKeyNin] <string[]>]
 [[-GatewayIpsContains] <string[]>] [[-ManufacturerNin] <string[]>] [[-Surfaces] <string[]>]
 [[-AgentPendingActions] <string[]>] [[-OsNameVersionNin] <string[]>]
 [[-MissingCoverageNin] <string[]>] [[-SerialNumber] <string[]>] [[-AssetStatusNin] <string[]>]
 [[-LastActiveDtBetween] <string>] [[-SortBy] <string>] [[-DetectedFromSite] <string[]>]
 [[-IdentityAdContains] <string[]>] [[-AgentInstallerType] <string[]>]
 [[-AgentDiskMetricsVolumeType] <string[]>] [[-LegacyIdentityPolicyNameContains] <string[]>]
 [[-EppUnsupportedUnknown] <string[]>] [[-AgentHealthStatusNin] <string[]>]
 [[-AgentRangerVersionNin] <string[]>] [[-DeviceReviewNin] <string[]>]
 [[-RangerTagKeyValueContains] <string[]>] [[-AssetContactEmailNin] <string[]>]
 [[-AgentDiskMetricsFreePercentageLte] <double>] [[-AlertSeverity] <string[]>]
 [[-AccountIds] <string[]>] [[-SerialNumberNin] <string[]>] [[-AgentDecommissioned] <bool[]>]
 [[-AgentSubscribeOnDtBetween] <string>] [[-DomainContains] <string[]>]
 [[-OsNameVersionContains] <string[]>] [[-ResourceTypeNin] <string[]>]
 [[-GatewayMacsContains] <string[]>] [[-AgentCustomerIdentifierContains] <string[]>]
 [[-OsNin] <string[]>] [[-ManufacturerContains] <string[]>] [[-AssetContactEmail] <string[]>]
 [[-UdpPorts] <string[]>] [[-RiskFactors] <string[]>] [[-AgentFullDiskScanDtBetween] <string>]
 [[-AgentAntiTamperingStatusNin] <string[]>] [[-AssetEnvironment] <string[]>]
 [[-OsFamily] <string[]>] [[-IdentityAdUserContains] <string[]>] [[-SurfacesNin] <string[]>]
 [[-AdsEnabled] <bool[]>] [[-RangerTagsKeyNin] <string[]>] [[-AgentLocation] <string[]>]
 [[-AgentPendingActionsNin] <string[]>] [[-IdIn] <string[]>] [[-AgentUninstalled] <bool[]>]
 [[-ResourceTypeContains] <string[]>] [[-MemoryReadableNin] <string[]>]
 [[-AgentUuidContains] <string[]>] [[-TagsKeyValue] <string[]>] [[-SortOrder] <string>]
 [[-RangerTagsKeyValue] <string[]>] [[-IsDcServer] <bool[]>]
 [[-AgentLocationAwarenessContains] <string[]>] [[-CountOnly] <bool>]
 [[-IdentityAdUserDistinguishedNameContains] <string[]>] [[-OsFamilyNin] <string[]>]
 [[-AgentOperationalState] <string[]>] [[-AgentNetworkStatus] <string[]>] [[-Names] <string[]>]
 [[-AgentVssServiceStatus] <string[]>] [[-MacAddressesContains] <string[]>] [[-Cursor] <string>]
 [[-AgentRangerStatusNin] <string[]>] [[-DetectedFromSiteNin] <string[]>]
 [[-NameContains] <string[]>] [[-ApplicationName] <string[]>] [[-AgentPendingUninstall] <bool[]>]
 [[-FirstSeenDtBetween] <string>] [[-LastUpdateDtBetween] <string>]
 [[-AgentAntiTamperingStatus] <string[]>] [[-AgentAgentVersionNin] <string[]>]
 [[-OsVersion] <string[]>] [[-AssetCriticality] <string[]>] [[-SkipCount] <bool>]
 [[-DiscoveryMethodsNin] <string[]>] [[-AgentVssServiceStatusNin] <string[]>]
 [[-AgentVssLastSnapshotDtBetween] <string>] [[-AgentHasLocalConfig] <bool[]>]
 [[-AllTagsKeyNexists] <string[]>] [[-AgentMissingPermissionsNin] <string[]>]
 [[-AgentPendingUpgrade] <bool[]>] [[-Manufacturer] <string[]>]
 [[-AgentVssRollbackStatus] <string[]>] [[-SiteIds] <string[]>]
 [[-AgentInstallerTypeNin] <string[]>] [[-S1UpdatedAtBetween] <string>] [[-ResourceType] <string[]>]
 [[-AssetEnvironmentNin] <string[]>] [[-NamesNin] <string[]>] [[-AgentUuid] <string[]>]
 [[-CoreCount] <long[]>] [[-OsVersionNin] <string[]>] [[-SubCategoryNin] <string[]>]
 [[-DiscoveryMethods] <string[]>] [[-InfectionStatus] <string[]>] [[-TcpPorts] <string[]>]
 [[-ActiveCoverage] <string[]>] [[-CountsFor] <string[]>] [[-CoreCountNin] <long[]>]
 [[-CsvFilterId] <long>] [[-RangerTagKeyContains] <string[]>] [[-RangerTagsKeyValueNin] <string[]>]
 [[-ArchitectureNin] <string[]>] [[-IdentityAdMachineDistinguishedNameContains] <string[]>]
 [[-AgentS1AgentLiveUpdatesVersionContains] <string[]>] [[-AgentNetworkStatusNin] <string[]>]
 [[-SubCategory] <string[]>] [[-AgentRangerStatus] <string[]>] [[-OsVersionContains] <string[]>]
 [[-DeviceReview] <string[]>] [[-AllTagsKey] <string[]>] [[-SerialNumberContains] <string[]>]
 [[-HostnamesContains] <string[]>] [[-IdentityAdMachineMembershipContains] <string[]>]
 [[-Limit] <long>] [[-AgentVssRollbackStatusNin] <string[]>]
 [[-AgentConsoleMigrationStatus] <string[]>] [[-Architecture] <string[]>]
 [[-IdentityAdUserMembershipContains] <string[]>] [[-AgentDvConnectivityNin] <string[]>]
 [[-AgentVssProtectionStatus] <string[]>] [[-IdContains] <string[]>]
 [[-InternalIpsContains] <string[]>] [[-AssetStatus] <string[]>]
 [[-EppUnsupportedUnknownNin] <string[]>] [[-AgentConfigurableNetworkQuarantine] <bool[]>]
 [[-AgentHealthStatus] <string[]>] [[-AgentRangerVersion] <string[]>]
 [[-AgentDiskMetricsVolumeTypeNin] <string[]>] [[-DomainNin] <string[]>]
 [[-AgentLastLoggedInUserContains] <string[]>] [[-TagsKeyValueNin] <string[]>]
 [[-AgentAgentVersion] <string[]>] [[-AllTagsKeyExists] <string[]>]
 [[-AgentDiskMetricsFreePercentageGte] <double>] [[-AgentAgentVersionContains] <string[]>]
 [[-Domain] <string[]>] [[-AgentVssVolumesDiffAreaFreePercentageBetween] <string>]
 [[-AgentDiskEncryption] <bool[]>] [[-InfectionStatusNin] <string[]>] [[-OsNameVersion] <string[]>]
 [-AllResults] [-Raw] [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1XdrAssetsWorkstationExport

## DESCRIPTION

The Get-SentinelOneXdrAssetsWorkstationExport cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/workstation/export endpoint (Export assets to CSV or JSON)

Returns the results for given inventory filter in a CSV or JSON format

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneXdrAssetsWorkstationExport -ExportFormat 'csv'
```

Returns the result of the /web/api/v2.1/xdr/assets/workstation/export endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneXdrAssetsWorkstationExport -ExportFormat 'csv' -AccountIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/xdr/assets/workstation/export endpoint limited to the defined AccountIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneXdrAssetsWorkstationExport -ExportFormat 'csv' -AllResults
```

Returns every item from the /web/api/v2.1/xdr/assets/workstation/export endpoint by following the pagination cursor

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
  Position: 62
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
  Position: 139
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
  Position: 32
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AdsEnabled

ADS Enabled

```yaml
Type: System.Boolean[]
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

### -AgentAgentVersion

The agent version

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 175
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentAgentVersionContains

The agent version

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentAgentVersion__contains
ParameterSets:
- Name: (All)
  Position: 178
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentAgentVersionNin

The agent version (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentAgentVersion__nin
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

### -AgentAntiTamperingStatus

The agent anti tampering status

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

### -AgentAntiTamperingStatusNin

The agent anti tampering status (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentAntiTamperingStatus__nin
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

### -AgentConfigurableNetworkQuarantine

Whether the agent can configure network quarantine

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 168
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentConfigurableNetworkQuarantineNin

Whether the agent can configure network quarantine (not in)

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentConfigurableNetworkQuarantine__nin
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

### -AgentConsoleConnectivity

The agent console connectivity

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentConsoleMigrationStatus

The agent console migration status

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 159
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentConsoleMigrationStatusNin

The agent console migration status (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentConsoleMigrationStatus__nin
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

### -AgentCustomerIdentifierContains

The customer identifier

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentCustomerIdentifier__contains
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

### -AgentDecommissioned

Whether the agent is decommissioned

```yaml
Type: System.Boolean[]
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

### -AgentDiskEncryption

The agent disk encryption

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 181
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentDiskMetricsFreePercentageBetween

The agent free disk percentage on any of the disks

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentDiskMetricsFreePercentage__between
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

### -AgentDiskMetricsFreePercentageGte

The agent free disk percentage on any of the disks

```yaml
Type: System.Double
DefaultValue: 0
SupportsWildcards: false
Aliases:
- agentDiskMetricsFreePercentage__gte
ParameterSets:
- Name: (All)
  Position: 177
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentDiskMetricsFreePercentageLte

The agent free disk percentage on any of the disks

```yaml
Type: System.Double
DefaultValue: 0
SupportsWildcards: false
Aliases:
- agentDiskMetricsFreePercentage__lte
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

### -AgentDiskMetricsVolumeType

The agent disk metrics volume type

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

### -AgentDiskMetricsVolumeTypeNin

The agent disk metrics volume type (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentDiskMetricsVolumeType__nin
ParameterSets:
- Name: (All)
  Position: 171
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentDvConnectivity

The connection status between the agent and the SDL service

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

### -AgentDvConnectivityLastUpdatedDtBetween

The SDL connectivity last active

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentDvConnectivityLastUpdatedDt__between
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

### -AgentDvConnectivityNin

The connection status between the agent and the SDL service (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentDvConnectivity__nin
ParameterSets:
- Name: (All)
  Position: 162
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentFullDiskScanDtBetween

The agent full disk scan date

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentFullDiskScanDt__between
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

### -AgentHasLocalConfig

Whether the agent has local configuration

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentHealthStatus

The agent health status

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 169
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentHealthStatusNin

The agent health status (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentHealthStatus__nin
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

### -AgentIdrConnectivity

The agent Idr connectivity

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentInstallerType

The agent installer type

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentInstallerTypeNin

The agent installer type (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentInstallerType__nin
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

### -AgentLastLoggedInUserContains

The last logged in user

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentLastLoggedInUser__contains
ParameterSets:
- Name: (All)
  Position: 173
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentLocation

The agent location

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentLocationAwarenessContains

The location awareness

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentLocationAwareness__contains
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

### -AgentLocationNin

The agent location (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentLocation__nin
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

### -AgentMissingPermissions

The agent missing permissions

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentMissingPermissionsNin

The agent missing permissions (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentMissingPermissions__nin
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

### -AgentNetworkStatus

The agent network status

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

### -AgentNetworkStatusNin

The agent network status (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentNetworkStatus__nin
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

### -AgentOperationalState

The agent operational state

```yaml
Type: System.String[]
DefaultValue: ''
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

### -AgentOperationalStateNin

The agent operational state (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentOperationalState__nin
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

### -AgentPendingActions

The agent pending actions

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

### -AgentPendingActionsNin

The agent pending actions (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentPendingActions__nin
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

### -AgentPendingUninstall

Whether the agent is pending uninstall

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentPendingUpgrade

Whether the agent is pending upgrade

```yaml
Type: System.Boolean[]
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

### -AgentRangerStatus

The agent network scanner status

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentRangerStatusNin

The agent network scanner status (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentRangerStatus__nin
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

### -AgentRangerVersion

The agent network scanner version

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 170
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentRangerVersionNin

The agent network scanner version (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentRangerVersion__nin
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

### -AgentS1AgentLiveUpdatesVersionContains

Live update ID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentS1AgentLiveUpdatesVersion__contains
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

### -AgentSubscribeOnDtBetween

The agent subscribe time

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentSubscribeOnDt__between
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

### -AgentUninstalled

Whether the agent is uninstalled

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentUuid

Match by the agent UUID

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

### -AgentUuidContains

The UUID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentUuid__contains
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

### -AgentVssLastSnapshotDtBetween

The agent VSS last snapshot date

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentVssLastSnapshotDt__between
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

### -AgentVssProtectionStatus

The agent VSS protection status

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 163
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentVssProtectionStatusNin

The agent VSS protection status (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentVssProtectionStatus__nin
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

### -AgentVssRollbackStatus

The agent VSS rollback status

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

### -AgentVssRollbackStatusNin

The agent VSS rollback status (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentVssRollbackStatus__nin
ParameterSets:
- Name: (All)
  Position: 158
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgentVssServiceStatus

The agent VSS service status

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentVssServiceStatusNin

The agent VSS service status (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentVssServiceStatus__nin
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

### -AgentVssVolumesDiffAreaFreePercentageBetween

The agent free VSS volume percentage on any of the volumes

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentVssVolumesDiffAreaFreePercentage__between
ParameterSets:
- Name: (All)
  Position: 180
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
  Position: 61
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
  Position: 153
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
  Position: 176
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
  Position: 121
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
  Position: 38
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
  Position: 35
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ApplicationName

The name of the application installed on a workstation or a server

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -Architecture

The architecture of the device

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 160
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
  Position: 145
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
  Position: 73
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
  Position: 59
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
  Position: 115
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
  Position: 3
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
  Position: 78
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
  Position: 130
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
  Position: 166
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
  Position: 46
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
  Position: 133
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
  Position: 141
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
  Position: 96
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
  Position: 140
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CpuContains

The CPU

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cpu__contains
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

### -CsvFilterId

The ID of the CSV file to filter by

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases: []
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
  Position: 104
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
  Position: 49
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
  Position: 106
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
  Position: 152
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
  Position: 57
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
  Position: 136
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
  Position: 117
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
  Position: 179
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
  Position: 66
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
  Position: 172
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
  Position: 54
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
  Position: 167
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
  Position: 110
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
  Position: 39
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
  Position: 69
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
  Position: 26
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
  Position: 155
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
  Position: 164
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IdentityAdContains

Any AD string

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- identityAd__contains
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

### -IdentityAdMachineContains

AD machine or its groups

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- identityAdMachine__contains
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

### -IdentityAdMachineDistinguishedNameContains

AD machine DN

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- identityAdMachineDistinguishedName__contains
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

### -IdentityAdMachineMembershipContains

AD machine groups

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- identityAdMachineMembership__contains
ParameterSets:
- Name: (All)
  Position: 156
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IdentityAdUserContains

AD user or their groups

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- identityAdUser__contains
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

### -IdentityAdUserDistinguishedNameContains

AD user DN

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- identityAdUserDistinguishedName__contains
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

### -IdentityAdUserMembershipContains

AD user groups

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- identityAdUserMembership__contains
ParameterSets:
- Name: (All)
  Position: 161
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
  Position: 86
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
  Position: 23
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
  Position: 137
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
  Position: 182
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
  Position: 165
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
  Position: 13
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -IsAdConnector

Is AD Connector

```yaml
Type: System.Boolean[]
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

### -IsDcServer

Is DC Server

```yaml
Type: System.Boolean[]
DefaultValue: ''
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

### -LastActiveDtBetween

The last active date

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastActiveDt__between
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
  Position: 111
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LegacyIdentityPolicyName

Legacy Identity Policy Name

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

### -LegacyIdentityPolicyNameContains

The legacy identity policy name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- legacy_identity_policy_name__contains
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
  Position: 157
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
  Position: 103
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
  Position: 124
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
  Position: 72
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
  Position: 40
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
  Position: 12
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
  Position: 89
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
  Position: 44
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
  Position: 107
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
  Position: 101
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
  Position: 131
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
  Position: 36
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
  Position: 30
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
  Position: 25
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
  Position: 79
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
  Position: 98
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
  Position: 183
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
  Position: 67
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
  Position: 43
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
  Position: 71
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
  Position: 114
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
  Position: 151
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
  Position: 134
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
  Position: 143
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
  Position: 58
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
  Position: 29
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
  Position: 83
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
  Position: 93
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
  Position: 144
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
  Position: 129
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
  Position: 88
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
  Position: 68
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
  Position: 75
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
  Position: 17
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
  Position: 128
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SerialNumber

The serial number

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

### -SerialNumberContains

The serial number

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- serialNumber__contains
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

### -SerialNumberNin

The serial number (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- serialNumber__nin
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

### -SiteIds

List of Site IDs to filter by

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
  Position: 19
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
  Position: 116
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
  Position: 92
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
  Position: 149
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
  Position: 135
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
  Position: 28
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
  Position: 41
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
  Position: 81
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
  Position: 15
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
  Position: 10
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
  Position: 18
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
  Position: 8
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
  Position: 91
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
  Position: 14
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
  Position: 174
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
  Position: 138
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
  Position: 74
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

Endpoint : GET /web/api/v2.1/xdr/assets/workstation/export
Required permissions : XDR Inventory.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsWorkstationExport.html)

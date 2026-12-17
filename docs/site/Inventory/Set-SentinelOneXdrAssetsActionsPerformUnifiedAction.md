---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Inventory
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Set-SentinelOneXdrAssetsActionsPerformUnifiedAction.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: POST
PlatyPS schema version: 2024-05-01
title: Set-SentinelOneXdrAssetsActionsPerformUnifiedAction
---

# Set-SentinelOneXdrAssetsActionsPerformUnifiedAction

## SYNOPSIS

Perform an Action on selected assets/entities

## SYNTAX

### __AllParameterSets

```
Set-SentinelOneXdrAssetsActionsPerformUnifiedAction [[-TagsKeyContains] <string[]>]
 [[-AgentOperationalStateNin] <string[]>] [[-AssetCriticalityNin] <string[]>]
 [[-LegacyIdentityPolicyName] <string[]>] [[-InfectionStatusNin] <string[]>]
 [[-OsVersion] <string[]>] [[-StateNin] <string[]>] [[-GroupType] <long[]>]
 [[-MissingCoverage] <string[]>] [[-AllTagsKeyValue] <string[]>]
 [[-CloudProviderAccountNameNin] <string[]>] [[-AgentConsoleMigrationStatusNin] <string[]>]
 [[-K8sRunningOnNodesContains] <string[]>] [[-ObjectCategory] <string[]>]
 [[-CloudResourceIdContains] <string[]>] [[-CloudProviderSubscriptionIdContains] <string[]>]
 [[-TagsKeyNin] <string[]>] [[-AgentDiskMetricsFreePercentageBetween] <string>]
 [[-TagsKeyExists] <string[]>] [[-ScanStatusNin] <string[]>] [[-CpuContains] <string[]>]
 [[-Region] <string[]>] [[-MemoryReadable] <string[]>] [[-EncryptionTypeNin] <string[]>]
 [[-IpAddressContains] <string[]>] [[-TagsKeyValueContains] <string[]>]
 [[-UserPrincipalName] <string[]>] [[-CloudTagsKeyNin] <string[]>] [[-K8sRunningOnNodes] <string[]>]
 [[-TagsKey] <string[]>] [[-AgentVssProtectionStatusNin] <string[]>] [[-State] <string[]>]
 [[-RiskFactorsNin] <string[]>] [[-TagsKeyNexists] <string[]>] [[-EntraidGroupType] <string[]>]
 [[-IdentityAdMachineContains] <string[]>] [[-Classification] <string[]>]
 [[-CloudProviderAccountIdContains] <string[]>] [[-ImageNameContains] <string[]>]
 [[-AgentMissingPermissions] <string[]>] [[-IsAdConnector] <bool[]>]
 [[-AgentLocationNin] <string[]>] [[-Os] <string[]>] [[-GroupIds] <string[]>] [[-Mail] <string[]>]
 [[-AgentDvConnectivityLastUpdatedDtBetween] <string>] [[-SubnetsContains] <string[]>]
 [[-RangerTagsKey] <string[]>] [[-NetworkNameNin] <string[]>]
 [[-ThreatDetectionStatusNin] <string[]>] [[-OnPremisesSamAccountNameContains] <string[]>]
 [[-AgentDvConnectivity] <string[]>] [[-ActiveCoverageNin] <string[]>]
 [[-AgentConsoleConnectivity] <bool[]>] [[-AgentIdrConnectivity] <bool[]>]
 [[-AllTagsKeyValueNin] <string[]>] [[-NetworkName] <string[]>] [[-RegionNin] <string[]>]
 [[-AgentConfigurableNetworkQuarantineNin] <bool[]>] [[-AllTagsKeyNin] <string[]>]
 [[-GatewayIpsContains] <string[]>] [[-ManufacturerNin] <string[]>] [[-SamAccountName] <string[]>]
 [[-OnPremisesLastSyncTimeBetween] <string[]>] [[-CloudTagsKeyValueNin] <string[]>]
 [[-Surfaces] <string[]>] [[-ObjectCountNin] <long[]>] [[-OnPremisesDomainName] <string[]>]
 [[-Forest] <string[]>] [[-K8sResourceIdContains] <string[]>] [[-AgentPendingActions] <string[]>]
 [[-OsNameVersionNin] <string[]>] [[-SerialNumber] <string[]>] [[-MissingCoverageNin] <string[]>]
 [[-AssetStatusNin] <string[]>] [[-LastActiveDtBetween] <string>] [[-StateContains] <string[]>]
 [[-DetectedFromSite] <string[]>] [[-IdentityAdContains] <string[]>]
 [[-OnPremisesUserPrincipalNameContains] <string[]>] [[-AgentInstallerType] <string[]>]
 [[-LegacyIdentityPolicyNameContains] <string[]>] [[-OnPremisesSecurityIdentifier] <string[]>]
 [[-Privileged] <bool[]>] [[-EppUnsupportedUnknown] <string[]>]
 [[-AgentDiskMetricsVolumeType] <string[]>] [[-PasswordNeverExpire] <bool[]>]
 [[-RegionContains] <string[]>] [[-AgentHealthStatusNin] <string[]>]
 [[-AgentRangerVersionNin] <string[]>] [[-DeviceReviewNin] <string[]>]
 [[-ThreatDetectionPolicyStatus] <string[]>] [[-CloudProviderAccountName] <string[]>]
 [[-RangerTagKeyValueContains] <string[]>] [[-Deleted] <bool[]>] [[-SecurityEnabled] <string[]>]
 [[-AssetContactEmailNin] <string[]>] [[-OnPremisesSyncEnabled] <string[]>]
 [[-AgentDiskMetricsFreePercentageLte] <double>] [[-K8sNodeContains] <string[]>]
 [[-AlertSeverity] <string[]>] [[-MailContains] <string[]>] [[-CloudTagsKeyValue] <string[]>]
 [[-K8sNodeNin] <string[]>] [[-AccountIds] <string[]>] [[-SerialNumberNin] <string[]>]
 [[-AgentDecommissioned] <bool[]>] [[-AgentSubscribeOnDtBetween] <string>]
 [[-OnPremisesDistinguishedNameContains] <string[]>] [[-ExpirationTimeBetween] <string[]>]
 [[-DomainContains] <string[]>] [[-OsNameVersionContains] <string[]>]
 [[-ResourceTypeNin] <string[]>] [[-Names] <string[]>] [[-GatewayMacsContains] <string[]>]
 [[-OnPremisesDistinguishedName] <string[]>] [[-Cn] <string[]>]
 [[-AgentCustomerIdentifierContains] <string[]>] [[-OsNin] <string[]>] [[-K8sClusterNin] <string[]>]
 [[-CnContains] <string[]>] [[-OnPremisesUserPrincipalName] <string[]>]
 [[-K8sNamespaceContains] <string[]>] [[-CnNin] <string[]>] [[-ManufacturerContains] <string[]>]
 [[-OnPremisesDomainNameContains] <string[]>] [[-K8sResourceId] <string[]>]
 [[-LastLogonTimeBetween] <string>] [[-UdpPorts] <string[]>] [[-AssetContactEmail] <string[]>]
 [[-RiskFactors] <string[]>] [[-ObjectClassNin] <string[]>] [[-AgentFullDiskScanDtBetween] <string>]
 [[-K8sLabelsUnifiedKeyContains] <string[]>] [[-AgentAntiTamperingStatusNin] <string[]>]
 [[-ObjectCount] <long[]>] [[-AssetEnvironment] <string[]>] [[-OsFamily] <string[]>]
 [[-IdentityAdUserContains] <string[]>] [[-EntraidGroupTypeNin] <string[]>]
 [[-GivenName] <string[]>] [[-ForestNin] <string[]>] [[-SurfacesNin] <string[]>]
 [[-AdsEnabled] <bool[]>] [[-RangerTagsKeyNin] <string[]>] [[-EncryptionType] <string[]>]
 [[-OnPremisesSecurityIdentifierContains] <string[]>] [[-AgentLocation] <string[]>]
 [[-AgentPendingActionsNin] <string[]>] [[-IdIn] <string[]>] [[-AgentUninstalled] <bool[]>]
 [[-ProxyAddresses] <string[]>] [[-CloudTagsKeyValueContains] <string[]>]
 [[-ResourceTypeContains] <string[]>] [[-MemoryReadableNin] <string[]>]
 [[-K8sLabelsUnifiedKeyValueContains] <string[]>] [[-AgentUuidContains] <string[]>]
 [[-TagsKeyValue] <string[]>] [[-K8sClusterContains] <string[]>]
 [[-CloudProviderOrganizationUnitContains] <string[]>] [[-AssetCriticality] <string[]>]
 [[-RangerTagsKeyValue] <string[]>] [[-CloudProviderOrganizationContains] <string[]>]
 [[-AgentLocationAwarenessContains] <string[]>] [[-IsDcServer] <bool[]>]
 [[-SamAccountNameNin] <string[]>] [[-IdentityAdUserDistinguishedNameContains] <string[]>]
 [[-ObjectSidContains] <string[]>] [[-JobTitle] <string[]>] [[-GroupTypeNin] <long[]>]
 [[-OsFamilyNin] <string[]>] [[-AgentOperationalState] <string[]>] [[-UserAccountControl] <long[]>]
 [[-AgentNetworkStatus] <string[]>] [[-AgeGroup] <string[]>] [[-MacAddressesContains] <string[]>]
 [[-K8sCluster] <string[]>] [[-AgentVssServiceStatus] <string[]>]
 [[-ProxyAddressesContains] <string[]>] [[-AgentRangerStatusNin] <string[]>]
 [[-ObjectGuidContains] <string[]>] [[-DetectedFromSiteNin] <string[]>] [[-NameContains] <string[]>]
 [[-K8sAnnotationsUnifiedKeyContains] <string[]>] [[-ApplicationName] <string[]>]
 [[-ThreatDetectionStatusContains] <string[]>] [[-FirstSeenDtBetween] <string>]
 [[-LastUpdateDtBetween] <string>] [[-LockOutTimeBetween] <string>] [[-K8sNode] <string[]>]
 [[-AgentPendingUninstall] <bool[]>] [[-AgentAntiTamperingStatus] <string[]>]
 [[-DiscoveryMethodsNin] <string[]>] [[-CloudProviderAccountIdNin] <string[]>]
 [[-K8sClusterId] <string[]>] [[-AgentVssServiceStatusNin] <string[]>]
 [[-AgentVssLastSnapshotDtBetween] <string>] [[-AgentAgentVersionNin] <string[]>]
 [[-AgentHasLocalConfig] <bool[]>] [[-AllTagsKeyNexists] <string[]>]
 [[-AgentMissingPermissionsNin] <string[]>] [[-AgentPendingUpgrade] <bool[]>]
 [[-Manufacturer] <string[]>] [[-ServicePrincipalNameContains] <string[]>]
 [[-AgentVssRollbackStatus] <string[]>] [[-SiteIds] <string[]>] [[-DeletedTimeBetween] <string[]>]
 [[-S1UpdatedAtBetween] <string>] [[-AgentInstallerTypeNin] <string[]>] [[-ResourceType] <string[]>]
 [[-AssetEnvironmentNin] <string[]>] [[-K8sVersionNin] <string[]>] [[-NamesNin] <string[]>]
 [[-AgentUuid] <string[]>] [[-CloudTagsKey] <string[]>] [[-CoreCount] <long[]>]
 [[-OsVersionNin] <string[]>] [[-ServiceAccount] <bool[]>] [[-SubCategoryNin] <string[]>]
 [[-DiscoveryMethods] <string[]>] [[-K8sVersion] <string[]>] [[-InfectionStatus] <string[]>]
 [[-TcpPorts] <string[]>] [[-GivenNameContains] <string[]>] [[-ActiveCoverage] <string[]>]
 [[-CountsFor] <string[]>] [[-CoreCountNin] <long[]>] [[-RangerTagKeyContains] <string[]>]
 [[-ThreatDetectionStatus] <string[]>] [[-RangerTagsKeyValueNin] <string[]>]
 [[-ArchitectureNin] <string[]>] [[-K8sNamespace] <string[]>]
 [[-IdentityAdMachineDistinguishedNameContains] <string[]>]
 [[-AgentS1AgentLiveUpdatesVersionContains] <string[]>] [[-K8sType] <string[]>]
 [[-OnPremisesSamAccountName] <string[]>] [[-UserPrincipalNameContains] <string[]>]
 [[-UniqueName] <string[]>] [[-CloudProviderAccountId] <string[]>]
 [[-AgentNetworkStatusNin] <string[]>] [[-IsRogues] <bool[]>] [[-SubCategory] <string[]>]
 [[-OsNameVersion] <string[]>] [[-OnPremisesImmutableId] <string[]>]
 [[-AgentRangerStatus] <string[]>] [[-OsVersionContains] <string[]>] [[-DeviceReview] <string[]>]
 [[-AllTagsKey] <string[]>] [[-SerialNumberContains] <string[]>] [[-HostnamesContains] <string[]>]
 [[-Department] <string[]>] [[-IdentityAdMachineMembershipContains] <string[]>]
 [[-OtherMailsContains] <string[]>] [[-K8sTypeNin] <string[]>]
 [[-DistinguishedNameContains] <string[]>] [[-ObjectClass] <string[]>]
 [[-ForestContains] <string[]>] [[-K8sAnnotationsUnifiedKeyValueContains] <string[]>]
 [[-OtherMails] <string[]>] [[-Visibility] <string[]>] [[-ScanStatusContains] <string[]>]
 [[-AgentVssRollbackStatusNin] <string[]>] [[-AgentConsoleMigrationStatus] <string[]>]
 [[-Architecture] <string[]>] [[-BadPasswordTimeBetween] <string>]
 [[-IdentityAdUserMembershipContains] <string[]>] [[-AgentDvConnectivityNin] <string[]>]
 [[-DisplayNameContains] <string[]>] [[-LastModifiedTimeBetween] <string>]
 [[-EmployeeType] <string[]>] [[-AgentVssProtectionStatus] <string[]>] [[-IdContains] <string[]>]
 [[-CloudProviderAccountNameContains] <string[]>] [[-InternalIpsContains] <string[]>]
 [[-AssetStatus] <string[]>] [[-EppUnsupportedUnknownNin] <string[]>] [[-Surname] <string[]>]
 [[-AgentConfigurableNetworkQuarantine] <bool[]>] [[-AgentHealthStatus] <string[]>]
 [[-AgentRangerVersion] <string[]>] [[-DomainNin] <string[]>]
 [[-AgentDiskMetricsVolumeTypeNin] <string[]>] [[-AgentLastLoggedInUserContains] <string[]>]
 [[-K8sClusterIdContains] <string[]>] [[-CloudTagsKeyContains] <string[]>]
 [[-TagsKeyValueNin] <string[]>] [[-AgentAgentVersion] <string[]>] [[-AllTagsKeyExists] <string[]>]
 [[-ObjectCategoryNin] <string[]>] [[-UserAccountControlNin] <long[]>]
 [[-AgentDiskMetricsFreePercentageGte] <double>] [[-AgentAgentVersionContains] <string[]>]
 [[-Domain] <string[]>] [[-UserPasswordExpiryTimeComputedBetween] <string>]
 [[-ScanStatus] <string[]>] [[-AgentVssVolumesDiffAreaFreePercentageBetween] <string>]
 [[-AgentDiskEncryption] <bool[]>] [[-Enabled] <bool[]>] [[-UserPrincipalNameNin] <string[]>]
 [[-CloudProviderProjectIdContains] <string[]>] [[-Data] <Object>] [-Raw] [-WhatIf] [-Confirm]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Set-S1XdrAssetsActionsPerformUnifiedAction

## DESCRIPTION

The Set-SentinelOneXdrAssetsActionsPerformUnifiedAction cmdlet invokes the POST method of the /web/api/v2.1/xdr/assets/actions/perform-unified-action endpoint (Perform an Action on selected assets/entities)

Perform an Action on selected assets/entities

This is a write function.
It changes data in SentinelOne.
Use -WhatIf to see the request without sending it

## EXAMPLES

### EXAMPLE 1

```powershell
Set-SentinelOneXdrAssetsActionsPerformUnifiedAction -WhatIf
```

Shows the POST request to the /web/api/v2.1/xdr/assets/actions/perform-unified-action endpoint without sending it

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
  Position: 104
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
  Position: 224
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
  Position: 52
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
  Position: 143
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -AgeGroup

Age Group

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -AgentAgentVersion

The agent version

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 286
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
  Position: 291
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
  Position: 197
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
  Position: 191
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
  Position: 134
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
  Position: 277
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
  Position: 58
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
  Position: 53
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
  Position: 262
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
  Position: 11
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
  Position: 117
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
  Position: 106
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
  Position: 296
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
  Position: 17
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
  Position: 290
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
  Position: 98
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
  Position: 85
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
  Position: 281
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
  Position: 51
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
  Position: 45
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
  Position: 266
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
  Position: 132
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
  Position: 198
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
  Position: 278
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
  Position: 88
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
  Position: 54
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
  Position: 80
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
  Position: 208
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
  Position: 282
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
  Position: 147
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
  Position: 163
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
  Position: 41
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
  Position: 39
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
  Position: 200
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
  Position: 173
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
  Position: 239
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
  Position: 171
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
  Position: 1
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
  Position: 70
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
  Position: 148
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
  Position: 190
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
  Position: 201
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
  Position: 244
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
  Position: 179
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
  Position: 279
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
  Position: 89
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
  Position: 233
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
  Position: 107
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
  Position: 150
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
  Position: 213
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
  Position: 156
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
  Position: 196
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
  Position: 270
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
  Position: 30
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
  Position: 204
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
  Position: 261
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
  Position: 177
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
  Position: 195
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
  Position: 295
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
  Position: 100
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
  Position: 247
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
  Position: 287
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
  Position: 199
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
  Position: 59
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
  Position: 9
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
  Position: 55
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
  Position: 184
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
  Position: 263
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
  Position: 230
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
  Position: 129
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
  Position: 96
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
  Position: 160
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
  Position: 136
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
  Position: 210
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
  Position: 274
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
  Position: 74
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -BadPasswordTimeBetween

Bad Password Time

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- badPasswordTime__between
ParameterSets:
- Name: (All)
  Position: 264
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Classification

Classification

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

### -CloudProviderAccountId

The cloud provider account id

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 238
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
  Position: 37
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
  Position: 193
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
  Position: 92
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
  Position: 272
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
  Position: 10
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
  Position: 162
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
  Position: 159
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
  Position: 299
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
  Position: 15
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
  Position: 14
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
  Position: 214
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
  Position: 284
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
  Position: 27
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
  Position: 102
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
  Position: 152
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
  Position: 64
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Cn

The LDAP Common Name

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

### -CnContains

The LDAP Common Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cn__contains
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

### -CnNin

The LDAP Common Name (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cn__nin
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

### -CoreCount

The number of cores

```yaml
Type: System.Int64[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 215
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
  Position: 226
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
  Position: 225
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
  Position: 20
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
- actionPath (string) - Action path
- id__in (object) - List of selected entity ids
- id__nin (object) - List of entity ids to exclude from select_all
- payload (any) - Payload

```yaml
Type: System.Object
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 300
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Deleted

Whether the AD Entity is deleted or not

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

### -DeletedTimeBetween

Deleted Time

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- deletedTime__between
ParameterSets:
- Name: (All)
  Position: 206
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Department

Department

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 250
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
  Position: 77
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
  Position: 181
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
  Position: 246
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
  Position: 90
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
  Position: 219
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
  Position: 192
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DisplayNameContains

The Display Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- displayName__contains
ParameterSets:
- Name: (All)
  Position: 267
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -DistinguishedNameContains

The Distinguished Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- distinguishedName__contains
ParameterSets:
- Name: (All)
  Position: 254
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
  Position: 292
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
  Position: 110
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
  Position: 280
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EmployeeType

Employee Type

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 269
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Enabled

Whether the Identity Group is enabled or not

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 297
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
  Position: 145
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
  Position: 23
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -EntraidGroupType

Entra ID Group Type

```yaml
Type: System.String[]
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

### -EntraidGroupTypeNin

Entra ID Group Type (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- entraidGroupType__nin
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

### -EppUnsupportedUnknown

The agent supported or unknown state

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
  Position: 275
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ExpirationTimeBetween

Expiration Time

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- expirationTime__between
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
  Position: 186
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Forest

The Forest Name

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

### -ForestContains

The Forest Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- forest__contains
ParameterSets:
- Name: (All)
  Position: 256
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ForestNin

The Forest Name (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- forest__nin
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
  Position: 60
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
  Position: 114
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GivenName

Given Name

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

### -GivenNameContains

Given Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- givenName__contains
ParameterSets:
- Name: (All)
  Position: 223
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
  Position: 43
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -GroupType

The Group Type

```yaml
Type: System.Int64[]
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

### -GroupTypeNin

The Group Type (not in)

```yaml
Type: System.Int64[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- groupType__nin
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
  Position: 249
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
  Position: 271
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
  Position: 78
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
  Position: 35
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
  Position: 232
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
  Position: 251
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
  Position: 138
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
  Position: 166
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
  Position: 265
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
  Position: 149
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
  Position: 38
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
  Position: 221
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
  Position: 4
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
  Position: 273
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
  Position: 24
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
  Position: 40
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
  Position: 164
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
  Position: 240
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -JobTitle

Job Title

```yaml
Type: System.String[]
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
  Position: 183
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
  Position: 257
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
  Position: 176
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
  Position: 158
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
  Position: 194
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
  Position: 283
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
  Position: 119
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
  Position: 133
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
  Position: 155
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
  Position: 231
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
  Position: 122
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
  Position: 189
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
  Position: 99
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
  Position: 103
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
  Position: 126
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
  Position: 69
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
  Position: 28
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
  Position: 12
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
  Position: 234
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
  Position: 253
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
  Position: 220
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
  Position: 211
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
  Position: 75
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LastLogonTimeBetween

The Last time of User Login

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastLogonTime__between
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

### -LastModifiedTimeBetween

Lock-out Time

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- last_modified_time__between
ParameterSets:
- Name: (All)
  Position: 268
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
  Position: 187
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
  Position: 3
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
  Position: 81
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -LockOutTimeBetween

Lock-out Time

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lockOutTime__between
ParameterSets:
- Name: (All)
  Position: 188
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
  Position: 175
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Mail

The Email Address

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

### -MailContains

The Email Address

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- mail__contains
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

### -Manufacturer

The manufacturer of the device

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 202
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
  Position: 124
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
  Position: 61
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
  Position: 22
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
  Position: 154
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
  Position: 8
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
  Position: 73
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
  Position: 182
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
  Position: 113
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
  Position: 212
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
  Position: 56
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
  Position: 48
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ObjectCategory

The Object Category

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

### -ObjectCategoryNin

The Object Category (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- objectCategory__nin
ParameterSets:
- Name: (All)
  Position: 288
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ObjectClass

The Object Class

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 255
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ObjectClassNin

The Object Class (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- objectClass__nin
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

### -ObjectCount

The number of objects in the bucket

```yaml
Type: System.Int64[]
DefaultValue: ''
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
  Position: 66
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ObjectGuidContains

The Object GUID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- objectGuid__contains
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

### -ObjectSidContains

The Object SID

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- objectSid__contains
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

### -OnPremisesDistinguishedName

On Premises Distinguished Name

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

### -OnPremisesDistinguishedNameContains

Defines the onPremisesDistinguishedName__contains value

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- onPremisesDistinguishedName__contains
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

### -OnPremisesDomainName

On Premises Domain Name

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

### -OnPremisesDomainNameContains

On Premises Distinguished Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- onPremisesDomainName__contains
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

### -OnPremisesImmutableId

On Premises Immutable Id

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 243
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OnPremisesLastSyncTimeBetween

On Premises Last Sync Time

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- onPremisesLastSyncTime__between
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

### -OnPremisesSamAccountName

On Premises SAM Account Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 235
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OnPremisesSamAccountNameContains

On Premises SAM Account Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- onPremisesSamAccountName__contains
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

### -OnPremisesSecurityIdentifier

On Premises Security Identifier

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

### -OnPremisesSecurityIdentifierContains

Defines the onPremisesSecurityIdentifier__contains value

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- onPremisesSecurityIdentifier__contains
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

### -OnPremisesSyncEnabled

On Premises Sync Enabled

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

### -OnPremisesUserPrincipalName

On Premises User Principal Name

```yaml
Type: System.String[]
DefaultValue: ''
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

### -OnPremisesUserPrincipalNameContains

On Premises User Principal Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- onPremisesUserPrincipalName__contains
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

### -Os

The operating system of the device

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

### -OsFamily

The operating system family of the device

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
  Position: 170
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
  Position: 242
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
  Position: 111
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
  Position: 71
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
  Position: 118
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
  Position: 5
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
  Position: 245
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
  Position: 216
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OtherMails

Other Mails

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 258
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -OtherMailsContains

Other Mails

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- otherMails__contains
ParameterSets:
- Name: (All)
  Position: 252
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -PasswordNeverExpire

Whether the password never expires

```yaml
Type: System.Boolean[]
DefaultValue: ''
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

### -Privileged

Whether the AD Entity is privileged or not

```yaml
Type: System.Boolean[]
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

### -ProxyAddresses

Proxy Addresses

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

### -ProxyAddressesContains

Proxy Addresses

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- proxyAddresses__contains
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
  Position: 227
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
  Position: 93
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
  Position: 47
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
  Position: 144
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
  Position: 161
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
  Position: 229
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
  Position: 21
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
  Position: 87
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
  Position: 57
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
  Position: 209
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
  Position: 153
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
  Position: 112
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
  Position: 130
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
  Position: 32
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
  Position: 207
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SamAccountName

The SAM Account Name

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

### -SamAccountNameNin

The SAM Account Name (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- samAccountName__nin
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

### -ScanStatus

The CDS malware scan status

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 294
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
  Position: 260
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
  Position: 19
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -SecurityEnabled

Security Enabled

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

### -SerialNumber

The serial number

```yaml
Type: System.String[]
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
  Position: 248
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
  Position: 105
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ServiceAccount

The Service Account

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 217
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -ServicePrincipalNameContains

The Service Principal Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- servicePrincipalName__contains
ParameterSets:
- Name: (All)
  Position: 203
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
  Position: 205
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
  Position: 31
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
  Position: 76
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
  Position: 6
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
  Position: 241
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
  Position: 218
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
  Position: 46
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
  Position: 65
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
  Position: 142
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Surname

Surname

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 276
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
  Position: 29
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
  Position: 18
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
  Position: 33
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
  Position: 16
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
  Position: 157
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
  Position: 25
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
  Position: 285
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
  Position: 222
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
  Position: 91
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
  Position: 228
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
  Position: 185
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
  Position: 49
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
  Position: 128
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -UniqueName

Unique Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 237
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -UserAccountControl

The User Account Control

```yaml
Type: System.Int64[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -UserAccountControlNin

The User Account Control (not in)

```yaml
Type: System.Int64[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- userAccountControl__nin
ParameterSets:
- Name: (All)
  Position: 289
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -UserPasswordExpiryTimeComputedBetween

The User Password Expiry Time

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- userPasswordExpiryTimeComputed__between
ParameterSets:
- Name: (All)
  Position: 293
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -UserPrincipalName

The User Principal Name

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

### -UserPrincipalNameContains

The User Principal Name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- userPrincipalName__contains
ParameterSets:
- Name: (All)
  Position: 236
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -UserPrincipalNameNin

The User Principal Name (not in)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- userPrincipalName__nin
ParameterSets:
- Name: (All)
  Position: 298
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -Visibility

Visibility

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
ParameterSets:
- Name: (All)
  Position: 259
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : POST /web/api/v2.1/xdr/assets/actions/perform-unified-action
Required permissions : XDR Inventory.create, XDR Inventory.delete, XDR Inventory.edit


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Set-SentinelOneXdrAssetsActionsPerformUnifiedAction.html)

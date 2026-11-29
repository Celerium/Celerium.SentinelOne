function Set-SentinelOneXdrAssetsActionsPerformUnifiedAction {
<#
    .SYNOPSIS
        Perform an Action on selected assets/entities

    .DESCRIPTION
        The Set-SentinelOneXdrAssetsActionsPerformUnifiedAction cmdlet invokes the POST method of the /web/api/v2.1/xdr/assets/actions/perform-unified-action endpoint (Perform an Action on selected assets/entities)

        Perform an Action on selected assets/entities

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER TagsKeyContains
        Free-text filter by tag key (supports multiple values)

    .PARAMETER AgentOperationalStateNin
        The agent operational state (not in)

    .PARAMETER AssetCriticalityNin
        The criticality that each asset belongs to (not in)

        Allowed values:
        'critical', 'high', 'medium', 'low', '--'

    .PARAMETER LegacyIdentityPolicyName
        Legacy Identity Policy Name

    .PARAMETER InfectionStatusNin
        The status alerts of the asset (not in)

        Allowed values:
        'Infected', 'Healthy'

    .PARAMETER OsVersion
        The operating system version of the device

    .PARAMETER StateNin
        The state of the instance (not in)

    .PARAMETER GroupType
        The Group Type

    .PARAMETER MissingCoverage
        The missing coverage for the asset

        Allowed values:
        'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

    .PARAMETER AllTagsKeyValue
        User and cloud tags

    .PARAMETER CloudProviderAccountNameNin
        The cloud provider account name (not in)

    .PARAMETER AgentConsoleMigrationStatusNin
        The agent console migration status (not in)

    .PARAMETER K8sRunningOnNodesContains
        Running on nodes

    .PARAMETER ObjectCategory
        The Object Category

    .PARAMETER CloudResourceIdContains
        The cloud resource ID

    .PARAMETER CloudProviderSubscriptionIdContains
        The cloud provider subscription ID

    .PARAMETER TagsKeyNin
        Tag Keys (not in)

    .PARAMETER AgentDiskMetricsFreePercentageBetween
        The agent free disk percentage on any of the disks

    .PARAMETER TagsKeyExists
        Tag Keys exists

    .PARAMETER ScanStatusNin
        The CDS malware scan status (not in)

    .PARAMETER CpuContains
        The CPU

    .PARAMETER Region
        The region

    .PARAMETER MemoryReadable
        The memory of the device in human readable format

    .PARAMETER EncryptionTypeNin
        The encryption type (not in)

    .PARAMETER IpAddressContains
        The IP addresses

    .PARAMETER TagsKeyValueContains
        Free-text filter by tag key value (supports multiple values)

    .PARAMETER UserPrincipalName
        The User Principal Name

    .PARAMETER CloudTagsKeyNin
        The cloud tags key (not in)

    .PARAMETER K8sRunningOnNodes
        Running on Nodes

    .PARAMETER TagsKey
        Tag Keys

    .PARAMETER AgentVssProtectionStatusNin
        The agent VSS protection status (not in)

    .PARAMETER State
        The state of the instance

    .PARAMETER RiskFactorsNin
        The risk factors associated with the asset (not in)

        Allowed values:
        'Unresolved Alerts', 'High Value'

    .PARAMETER TagsKeyNexists
        Tag Keys not exists

    .PARAMETER EntraidGroupType
        Entra ID Group Type

    .PARAMETER IdentityAdMachineContains
        AD machine or its groups

    .PARAMETER Classification
        Classification

    .PARAMETER CloudProviderAccountIdContains
        The cloud provider account ID

    .PARAMETER ImageNameContains
        Free-text filter by the image name

    .PARAMETER AgentMissingPermissions
        The agent missing permissions

    .PARAMETER IsAdConnector
        Is AD Connector

    .PARAMETER AgentLocationNin
        The agent location (not in)

    .PARAMETER Os
        The operating system of the device

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Mail
        The Email Address

    .PARAMETER AgentDvConnectivityLastUpdatedDtBetween
        The SDL connectivity last active

    .PARAMETER SubnetsContains
        The subnets

    .PARAMETER RangerTagsKey
        The ranger tags key

    .PARAMETER NetworkNameNin
        The network name (not in)

    .PARAMETER ThreatDetectionStatusNin
        Threat Detection Status (not in)

    .PARAMETER OnPremisesSamAccountNameContains
        On Premises SAM Account Name

    .PARAMETER AgentDvConnectivity
        The connection status between the agent and the SDL service

    .PARAMETER ActiveCoverageNin
        The active coverage for the asset (not in)

        Allowed values:
        'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

    .PARAMETER AgentConsoleConnectivity
        The agent console connectivity

    .PARAMETER AgentIdrConnectivity
        The agent Idr connectivity

    .PARAMETER AllTagsKeyValueNin
        User and cloud tags (not in)

    .PARAMETER NetworkName
        The network name

    .PARAMETER RegionNin
        The region (not in)

    .PARAMETER AgentConfigurableNetworkQuarantineNin
        Whether the agent can configure network quarantine (not in)

    .PARAMETER AllTagsKeyNin
        User and cloud tag keys (not in)

    .PARAMETER GatewayIpsContains
        The gateway IPs

    .PARAMETER ManufacturerNin
        The manufacturer of the device (not in)

    .PARAMETER SamAccountName
        The SAM Account Name

    .PARAMETER OnPremisesLastSyncTimeBetween
        On Premises Last Sync Time

    .PARAMETER CloudTagsKeyValueNin
        The cloud tags key value (not in)

    .PARAMETER Surfaces
        The Surface that each asset belongs to

        Allowed values:
        'Cloud', 'Identity', 'Network', 'Endpoint', 'Network Discovery'

    .PARAMETER ObjectCountNin
        The number of objects in the bucket (not in)

    .PARAMETER OnPremisesDomainName
        On Premises Domain Name

    .PARAMETER Forest
        The Forest Name

    .PARAMETER K8sResourceIdContains
        Kubernetes Resource ID

    .PARAMETER AgentPendingActions
        The agent pending actions

    .PARAMETER OsNameVersionNin
        The operating system name and version of the device (not in)

    .PARAMETER SerialNumber
        The serial number

    .PARAMETER MissingCoverageNin
        The missing coverage for the asset (not in)

        Allowed values:
        'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

    .PARAMETER AssetStatusNin
        The status of the asset (not in)

        Allowed values:
        'Active', 'Inactive'

    .PARAMETER LastActiveDtBetween
        The last active date

    .PARAMETER StateContains
        The state

    .PARAMETER DetectedFromSite
        The site from which the device was detected

    .PARAMETER IdentityAdContains
        Any AD string

    .PARAMETER OnPremisesUserPrincipalNameContains
        On Premises User Principal Name

    .PARAMETER AgentInstallerType
        The agent installer type

    .PARAMETER LegacyIdentityPolicyNameContains
        The legacy identity policy name

    .PARAMETER OnPremisesSecurityIdentifier
        On Premises Security Identifier

    .PARAMETER Privileged
        Whether the AD Entity is privileged or not

    .PARAMETER EppUnsupportedUnknown
        The agent supported or unknown state

    .PARAMETER AgentDiskMetricsVolumeType
        The agent disk metrics volume type

    .PARAMETER PasswordNeverExpire
        Whether the password never expires

    .PARAMETER RegionContains
        The geographical area where cloud resources are hosted

    .PARAMETER AgentHealthStatusNin
        The agent health status (not in)

    .PARAMETER AgentRangerVersionNin
        The agent network scanner version (not in)

    .PARAMETER DeviceReviewNin
        The asset review (not in)

        Allowed values:
        'Not Reviewed', 'Under Analysis', 'Not Trusted', 'Allowed', ''

    .PARAMETER ThreatDetectionPolicyStatus
        Threat Detection Policy

    .PARAMETER CloudProviderAccountName
        The cloud provider account name

    .PARAMETER RangerTagKeyValueContains
        Free-text filter by Ranger tag key value (supports multiple values)

    .PARAMETER Deleted
        Whether the AD Entity is deleted or not

    .PARAMETER SecurityEnabled
        Security Enabled

    .PARAMETER AssetContactEmailNin
        Asset Contact Email (not in)

    .PARAMETER OnPremisesSyncEnabled
        On Premises Sync Enabled

    .PARAMETER AgentDiskMetricsFreePercentageLte
        The agent free disk percentage on any of the disks

    .PARAMETER K8sNodeContains
        The Kubernetes node

    .PARAMETER AlertSeverity
        The severity of the alert

    .PARAMETER MailContains
        The Email Address

    .PARAMETER CloudTagsKeyValue
        The cloud tags key value

    .PARAMETER K8sNodeNin
        The Kubernetes Node (not in)

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SerialNumberNin
        The serial number (not in)

    .PARAMETER AgentDecommissioned
        Whether the agent is decommissioned

    .PARAMETER AgentSubscribeOnDtBetween
        The agent subscribe time

    .PARAMETER OnPremisesDistinguishedNameContains
        Defines the onPremisesDistinguishedName__contains value

    .PARAMETER ExpirationTimeBetween
        Expiration Time

    .PARAMETER DomainContains
        The domain

    .PARAMETER OsNameVersionContains
        The OS names and versions

    .PARAMETER ResourceTypeNin
        The canonical name for the resource type (not in)

        Allowed values: 673 values are accepted, use tab completion to view them

    .PARAMETER Names
        Name

    .PARAMETER GatewayMacsContains
        The gateway MACs

    .PARAMETER OnPremisesDistinguishedName
        On Premises Distinguished Name

    .PARAMETER Cn
        The LDAP Common Name

    .PARAMETER AgentCustomerIdentifierContains
        The customer identifier

    .PARAMETER OsNin
        The operating system of the device (not in)

    .PARAMETER K8sClusterNin
        The Kubernetes Cluster (not in)

    .PARAMETER CnContains
        The LDAP Common Name

    .PARAMETER OnPremisesUserPrincipalName
        On Premises User Principal Name

    .PARAMETER K8sNamespaceContains
        Namespace Name

    .PARAMETER CnNin
        The LDAP Common Name (not in)

    .PARAMETER ManufacturerContains
        The manufacturer

    .PARAMETER OnPremisesDomainNameContains
        On Premises Distinguished Name

    .PARAMETER K8sResourceId
        The Kubernetes Resource ID

    .PARAMETER LastLogonTimeBetween
        The Last time of User Login

    .PARAMETER UdpPorts
        The UDP ports

    .PARAMETER AssetContactEmail
        Asset Contact Email

    .PARAMETER RiskFactors
        The risk factors associated with the asset

        Allowed values:
        'Unresolved Alerts', 'High Value'

    .PARAMETER ObjectClassNin
        The Object Class (not in)

    .PARAMETER AgentFullDiskScanDtBetween
        The agent full disk scan date

    .PARAMETER K8sLabelsUnifiedKeyContains
        Free-text filter by Kubernetes Labels key (supports multiple values)

    .PARAMETER AgentAntiTamperingStatusNin
        The agent anti tampering status (not in)

    .PARAMETER ObjectCount
        The number of objects in the bucket

    .PARAMETER AssetEnvironment
        The environment that the asset exists in - AWS | Azure | GCP | Active Directory

    .PARAMETER OsFamily
        The operating system family of the device

    .PARAMETER IdentityAdUserContains
        AD user or their groups

    .PARAMETER EntraidGroupTypeNin
        Entra ID Group Type (not in)

    .PARAMETER GivenName
        Given Name

    .PARAMETER ForestNin
        The Forest Name (not in)

    .PARAMETER SurfacesNin
        The Surface that each asset belongs to (not in)

        Allowed values:
        'Cloud', 'Identity', 'Network', 'Endpoint', 'Network Discovery'

    .PARAMETER AdsEnabled
        ADS Enabled

    .PARAMETER RangerTagsKeyNin
        The ranger tags key (not in)

    .PARAMETER EncryptionType
        The encryption type

    .PARAMETER OnPremisesSecurityIdentifierContains
        Defines the onPremisesSecurityIdentifier__contains value

    .PARAMETER AgentLocation
        The agent location

    .PARAMETER AgentPendingActionsNin
        The agent pending actions (not in)

    .PARAMETER IdIn
        The ID

    .PARAMETER AgentUninstalled
        Whether the agent is uninstalled

    .PARAMETER ProxyAddresses
        Proxy Addresses

    .PARAMETER CloudTagsKeyValueContains
        Free-text filter by cloud tag key value (supports multiple values)

    .PARAMETER ResourceTypeContains
        The Asset Type

    .PARAMETER MemoryReadableNin
        The memory of the device in human readable format (not in)

    .PARAMETER K8sLabelsUnifiedKeyValueContains
        Free-text filter by Kubernetes Labels key value (supports multiple values)

    .PARAMETER AgentUuidContains
        The UUID

    .PARAMETER TagsKeyValue
        Tags

    .PARAMETER K8sClusterContains
        The Kubernetes cluster

    .PARAMETER CloudProviderOrganizationUnitContains
        The cloud provider organization unit

    .PARAMETER AssetCriticality
        The criticality that each asset belongs to

        Allowed values:
        'critical', 'high', 'medium', 'low', '--'

    .PARAMETER RangerTagsKeyValue
        The ranger tags key value

    .PARAMETER CloudProviderOrganizationContains
        The cloud provider organization

    .PARAMETER AgentLocationAwarenessContains
        The location awareness

    .PARAMETER IsDcServer
        Is DC Server

    .PARAMETER SamAccountNameNin
        The SAM Account Name (not in)

    .PARAMETER IdentityAdUserDistinguishedNameContains
        AD user DN

    .PARAMETER ObjectSidContains
        The Object SID

    .PARAMETER JobTitle
        Job Title

    .PARAMETER GroupTypeNin
        The Group Type (not in)

    .PARAMETER OsFamilyNin
        The operating system family of the device (not in)

    .PARAMETER AgentOperationalState
        The agent operational state

    .PARAMETER UserAccountControl
        The User Account Control

    .PARAMETER AgentNetworkStatus
        The agent network status

    .PARAMETER AgeGroup
        Age Group

    .PARAMETER MacAddressesContains
        The MAC addresses

    .PARAMETER K8sCluster
        The Kubernetes Cluster

    .PARAMETER AgentVssServiceStatus
        The agent VSS service status

    .PARAMETER ProxyAddressesContains
        Proxy Addresses

    .PARAMETER AgentRangerStatusNin
        The agent network scanner status (not in)

    .PARAMETER ObjectGuidContains
        The Object GUID

    .PARAMETER DetectedFromSiteNin
        The site from which the device was detected (not in)

    .PARAMETER NameContains
        The name

    .PARAMETER K8sAnnotationsUnifiedKeyContains
        Free-text filter by Kubernetes Annotations key (supports multiple values)

    .PARAMETER ApplicationName
        The name of the application installed on a workstation or a server

    .PARAMETER ThreatDetectionStatusContains
        The threat detection status

    .PARAMETER FirstSeenDtBetween
        The first seen date

    .PARAMETER LastUpdateDtBetween
        The last update date

    .PARAMETER LockOutTimeBetween
        Lock-out Time

    .PARAMETER K8sNode
        The Kubernetes Node

    .PARAMETER AgentPendingUninstall
        Whether the agent is pending uninstall

    .PARAMETER AgentAntiTamperingStatus
        The agent anti tampering status

    .PARAMETER DiscoveryMethodsNin
        The discovery methods (not in)

    .PARAMETER CloudProviderAccountIdNin
        The cloud provider account id (not in)

    .PARAMETER K8sClusterId
        The Kubernetes Cluster ID

    .PARAMETER AgentVssServiceStatusNin
        The agent VSS service status (not in)

    .PARAMETER AgentVssLastSnapshotDtBetween
        The agent VSS last snapshot date

    .PARAMETER AgentAgentVersionNin
        The agent version (not in)

    .PARAMETER AgentHasLocalConfig
        Whether the agent has local configuration

    .PARAMETER AllTagsKeyNexists
        User and cloud tag keys not exists

    .PARAMETER AgentMissingPermissionsNin
        The agent missing permissions (not in)

    .PARAMETER AgentPendingUpgrade
        Whether the agent is pending upgrade

    .PARAMETER Manufacturer
        The manufacturer of the device

    .PARAMETER ServicePrincipalNameContains
        The Service Principal Name

    .PARAMETER AgentVssRollbackStatus
        The agent VSS rollback status

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER DeletedTimeBetween
        Deleted Time

    .PARAMETER S1UpdatedAtBetween
        The Last Seen date and time for the asset

    .PARAMETER AgentInstallerTypeNin
        The agent installer type (not in)

    .PARAMETER ResourceType
        The canonical name for the resource type

        Allowed values: 673 values are accepted, use tab completion to view them

    .PARAMETER AssetEnvironmentNin
        The environment that the asset exists in - AWS | Azure | GCP | Active Directory (not in)

    .PARAMETER K8sVersionNin
        The Kubernetes Version (not in)

    .PARAMETER NamesNin
        Name (not in)

    .PARAMETER AgentUuid
        Match by the agent UUID

    .PARAMETER CloudTagsKey
        The cloud tags key

    .PARAMETER CoreCount
        The number of cores

    .PARAMETER OsVersionNin
        The operating system version of the device (not in)

    .PARAMETER ServiceAccount
        The Service Account

    .PARAMETER SubCategoryNin
        The sub-category that each resource belongs to (not in)

        Allowed values: 98 values are accepted, use tab completion to view them

    .PARAMETER DiscoveryMethods
        The discovery methods

    .PARAMETER K8sVersion
        The Kubernetes Version

    .PARAMETER InfectionStatus
        The status alerts of the asset

        Allowed values:
        'Infected', 'Healthy'

    .PARAMETER TcpPorts
        The TCP ports

    .PARAMETER GivenNameContains
        Given Name

    .PARAMETER ActiveCoverage
        The active coverage for the asset

        Allowed values:
        'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

    .PARAMETER CountsFor
        The columns for which filter count would be returned for

    .PARAMETER CoreCountNin
        The number of cores (not in)

    .PARAMETER RangerTagKeyContains
        Free-text filter by Ranger tag key (supports multiple values)

    .PARAMETER ThreatDetectionStatus
        Threat Detection Status

    .PARAMETER RangerTagsKeyValueNin
        The ranger tags key value (not in)

    .PARAMETER ArchitectureNin
        The architecture of the device (not in)

    .PARAMETER K8sNamespace
        The Kubernetes Namespace Name

    .PARAMETER IdentityAdMachineDistinguishedNameContains
        AD machine DN

    .PARAMETER AgentS1AgentLiveUpdatesVersionContains
        Live update ID

    .PARAMETER K8sType
        The Kubernetes Type

    .PARAMETER OnPremisesSamAccountName
        On Premises SAM Account Name

    .PARAMETER UserPrincipalNameContains
        The User Principal Name

    .PARAMETER UniqueName
        Unique Name

    .PARAMETER CloudProviderAccountId
        The cloud provider account id

    .PARAMETER AgentNetworkStatusNin
        The agent network status (not in)

    .PARAMETER IsRogues
        Whether the instance is a rogue or not

    .PARAMETER SubCategory
        The sub-category that each resource belongs to

        Allowed values: 98 values are accepted, use tab completion to view them

    .PARAMETER OsNameVersion
        The operating system name and version of the device

    .PARAMETER OnPremisesImmutableId
        On Premises Immutable Id

    .PARAMETER AgentRangerStatus
        The agent network scanner status

    .PARAMETER OsVersionContains
        The OS versions

    .PARAMETER DeviceReview
        The asset review

        Allowed values:
        'Not Reviewed', 'Under Analysis', 'Not Trusted', 'Allowed', ''

    .PARAMETER AllTagsKey
        User and cloud tag keys

    .PARAMETER SerialNumberContains
        The serial number

    .PARAMETER HostnamesContains
        The hostnames

    .PARAMETER Department
        Department

    .PARAMETER IdentityAdMachineMembershipContains
        AD machine groups

    .PARAMETER OtherMailsContains
        Other Mails

    .PARAMETER K8sTypeNin
        The Kubernetes Type (not in)

    .PARAMETER DistinguishedNameContains
        The Distinguished Name

    .PARAMETER ObjectClass
        The Object Class

    .PARAMETER ForestContains
        The Forest Name

    .PARAMETER K8sAnnotationsUnifiedKeyValueContains
        Free-text filter by Kubernetes Annotations key value (supports multiple values)

    .PARAMETER OtherMails
        Other Mails

    .PARAMETER Visibility
        Visibility

    .PARAMETER ScanStatusContains
        The CDS malware scan status

    .PARAMETER AgentVssRollbackStatusNin
        The agent VSS rollback status (not in)

    .PARAMETER AgentConsoleMigrationStatus
        The agent console migration status

    .PARAMETER Architecture
        The architecture of the device

    .PARAMETER BadPasswordTimeBetween
        Bad Password Time

    .PARAMETER IdentityAdUserMembershipContains
        AD user groups

    .PARAMETER AgentDvConnectivityNin
        The connection status between the agent and the SDL service (not in)

    .PARAMETER DisplayNameContains
        The Display Name

    .PARAMETER LastModifiedTimeBetween
        Lock-out Time

    .PARAMETER EmployeeType
        Employee Type

    .PARAMETER AgentVssProtectionStatus
        The agent VSS protection status

    .PARAMETER IdContains
        The ID

    .PARAMETER CloudProviderAccountNameContains
        The cloud provider account name

    .PARAMETER InternalIpsContains
        The internal IPs

    .PARAMETER AssetStatus
        The status of the asset

        Allowed values:
        'Active', 'Inactive'

    .PARAMETER EppUnsupportedUnknownNin
        The agent supported or unknown state (not in)

    .PARAMETER Surname
        Surname

    .PARAMETER AgentConfigurableNetworkQuarantine
        Whether the agent can configure network quarantine

    .PARAMETER AgentHealthStatus
        The agent health status

    .PARAMETER AgentRangerVersion
        The agent network scanner version

    .PARAMETER DomainNin
        The domain of the device (not in)

    .PARAMETER AgentDiskMetricsVolumeTypeNin
        The agent disk metrics volume type (not in)

    .PARAMETER AgentLastLoggedInUserContains
        The last logged in user

    .PARAMETER K8sClusterIdContains
        Kubernetes Cluster ID

    .PARAMETER CloudTagsKeyContains
        Free-text filter by cloud tag key (supports multiple values)

    .PARAMETER TagsKeyValueNin
        Tags (not in)

    .PARAMETER AgentAgentVersion
        The agent version

    .PARAMETER AllTagsKeyExists
        User and cloud tag keys exists

    .PARAMETER ObjectCategoryNin
        The Object Category (not in)

    .PARAMETER UserAccountControlNin
        The User Account Control (not in)

    .PARAMETER AgentDiskMetricsFreePercentageGte
        The agent free disk percentage on any of the disks

    .PARAMETER AgentAgentVersionContains
        The agent version

    .PARAMETER Domain
        The domain of the device

    .PARAMETER UserPasswordExpiryTimeComputedBetween
        The User Password Expiry Time

    .PARAMETER ScanStatus
        The CDS malware scan status

    .PARAMETER AgentVssVolumesDiffAreaFreePercentageBetween
        The agent free VSS volume percentage on any of the volumes

    .PARAMETER AgentDiskEncryption
        The agent disk encryption

    .PARAMETER Enabled
        Whether the Identity Group is enabled or not

    .PARAMETER UserPrincipalNameNin
        The User Principal Name (not in)

    .PARAMETER CloudProviderProjectIdContains
        The cloud provider project ID

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - actionPath (string) - Action path
        - id__in (object) - List of selected entity ids
        - id__nin (object) - List of entity ids to exclude from select_all
        - payload (any) - Payload

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrAssetsActionsPerformUnifiedAction -WhatIf

        Shows the POST request to the /web/api/v2.1/xdr/assets/actions/perform-unified-action endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/xdr/assets/actions/perform-unified-action
        Required permissions : XDR Inventory.create, XDR Inventory.delete, XDR Inventory.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Set-SentinelOneXdrAssetsActionsPerformUnifiedAction.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrAssetsActionsPerformUnifiedAction')]
    param (
        [Parameter(Mandatory = $false)]
        [Alias('tagsKey__contains')]
        [string[]]$TagsKeyContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentOperationalState__nin')]
        [string[]]$AgentOperationalStateNin,

        [Parameter(Mandatory = $false)]
        [Alias('assetCriticality__nin')]
        [ValidateSet('critical', 'high', 'medium', 'low', '--')]
        [string[]]$AssetCriticalityNin,

        [Parameter(Mandatory = $false)]
        [string[]]$LegacyIdentityPolicyName,

        [Parameter(Mandatory = $false)]
        [Alias('infectionStatus__nin')]
        [ValidateSet('Infected', 'Healthy')]
        [string[]]$InfectionStatusNin,

        [Parameter(Mandatory = $false)]
        [string[]]$OsVersion,

        [Parameter(Mandatory = $false)]
        [Alias('state__nin')]
        [string[]]$StateNin,

        [Parameter(Mandatory = $false)]
        [int64[]]$GroupType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR')]
        [string[]]$MissingCoverage,

        [Parameter(Mandatory = $false)]
        [string[]]$AllTagsKeyValue,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderAccountName__nin')]
        [string[]]$CloudProviderAccountNameNin,

        [Parameter(Mandatory = $false)]
        [Alias('agentConsoleMigrationStatus__nin')]
        [string[]]$AgentConsoleMigrationStatusNin,

        [Parameter(Mandatory = $false)]
        [Alias('k8sRunningOnNodes__contains')]
        [string[]]$K8sRunningOnNodesContains,

        [Parameter(Mandatory = $false)]
        [string[]]$ObjectCategory,

        [Parameter(Mandatory = $false)]
        [Alias('cloudResourceId__contains')]
        [string[]]$CloudResourceIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderSubscriptionId__contains')]
        [string[]]$CloudProviderSubscriptionIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('tagsKey__nin')]
        [string[]]$TagsKeyNin,

        [Parameter(Mandatory = $false)]
        [Alias('agentDiskMetricsFreePercentage__between')]
        [string]$AgentDiskMetricsFreePercentageBetween,

        [Parameter(Mandatory = $false)]
        [Alias('tagsKey__exists')]
        [string[]]$TagsKeyExists,

        [Parameter(Mandatory = $false)]
        [Alias('scanStatus__nin')]
        [string[]]$ScanStatusNin,

        [Parameter(Mandatory = $false)]
        [Alias('cpu__contains')]
        [string[]]$CpuContains,

        [Parameter(Mandatory = $false)]
        [string[]]$Region,

        [Parameter(Mandatory = $false)]
        [string[]]$MemoryReadable,

        [Parameter(Mandatory = $false)]
        [Alias('encryptionType__nin')]
        [string[]]$EncryptionTypeNin,

        [Parameter(Mandatory = $false)]
        [Alias('ipAddress__contains')]
        [string[]]$IpAddressContains,

        [Parameter(Mandatory = $false)]
        [Alias('tagsKeyValue__contains')]
        [string[]]$TagsKeyValueContains,

        [Parameter(Mandatory = $false)]
        [string[]]$UserPrincipalName,

        [Parameter(Mandatory = $false)]
        [Alias('cloudTagsKey__nin')]
        [string[]]$CloudTagsKeyNin,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sRunningOnNodes,

        [Parameter(Mandatory = $false)]
        [string[]]$TagsKey,

        [Parameter(Mandatory = $false)]
        [Alias('agentVssProtectionStatus__nin')]
        [string[]]$AgentVssProtectionStatusNin,

        [Parameter(Mandatory = $false)]
        [string[]]$State,

        [Parameter(Mandatory = $false)]
        [Alias('riskFactors__nin')]
        [ValidateSet('Unresolved Alerts', 'High Value')]
        [string[]]$RiskFactorsNin,

        [Parameter(Mandatory = $false)]
        [Alias('tagsKey__nexists')]
        [string[]]$TagsKeyNexists,

        [Parameter(Mandatory = $false)]
        [string[]]$EntraidGroupType,

        [Parameter(Mandatory = $false)]
        [Alias('identityAdMachine__contains')]
        [string[]]$IdentityAdMachineContains,

        [Parameter(Mandatory = $false)]
        [string[]]$Classification,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderAccountId__contains')]
        [string[]]$CloudProviderAccountIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('imageName__contains')]
        [string[]]$ImageNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentMissingPermissions,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsAdConnector,

        [Parameter(Mandatory = $false)]
        [Alias('agentLocation__nin')]
        [string[]]$AgentLocationNin,

        [Parameter(Mandatory = $false)]
        [string[]]$Os,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Mail,

        [Parameter(Mandatory = $false)]
        [Alias('agentDvConnectivityLastUpdatedDt__between')]
        [string]$AgentDvConnectivityLastUpdatedDtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('subnets__contains')]
        [string[]]$SubnetsContains,

        [Parameter(Mandatory = $false)]
        [string[]]$RangerTagsKey,

        [Parameter(Mandatory = $false)]
        [Alias('networkName__nin')]
        [string[]]$NetworkNameNin,

        [Parameter(Mandatory = $false)]
        [Alias('threatDetectionStatus__nin')]
        [string[]]$ThreatDetectionStatusNin,

        [Parameter(Mandatory = $false)]
        [Alias('onPremisesSamAccountName__contains')]
        [string[]]$OnPremisesSamAccountNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentDvConnectivity,

        [Parameter(Mandatory = $false)]
        [Alias('activeCoverage__nin')]
        [ValidateSet('CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR')]
        [string[]]$ActiveCoverageNin,

        [Parameter(Mandatory = $false)]
        [bool[]]$AgentConsoleConnectivity,

        [Parameter(Mandatory = $false)]
        [bool[]]$AgentIdrConnectivity,

        [Parameter(Mandatory = $false)]
        [Alias('allTagsKeyValue__nin')]
        [string[]]$AllTagsKeyValueNin,

        [Parameter(Mandatory = $false)]
        [string[]]$NetworkName,

        [Parameter(Mandatory = $false)]
        [Alias('region__nin')]
        [string[]]$RegionNin,

        [Parameter(Mandatory = $false)]
        [Alias('agentConfigurableNetworkQuarantine__nin')]
        [bool[]]$AgentConfigurableNetworkQuarantineNin,

        [Parameter(Mandatory = $false)]
        [Alias('allTagsKey__nin')]
        [string[]]$AllTagsKeyNin,

        [Parameter(Mandatory = $false)]
        [Alias('gatewayIps__contains')]
        [string[]]$GatewayIpsContains,

        [Parameter(Mandatory = $false)]
        [Alias('manufacturer__nin')]
        [string[]]$ManufacturerNin,

        [Parameter(Mandatory = $false)]
        [string[]]$SamAccountName,

        [Parameter(Mandatory = $false)]
        [Alias('onPremisesLastSyncTime__between')]
        [string[]]$OnPremisesLastSyncTimeBetween,

        [Parameter(Mandatory = $false)]
        [Alias('cloudTagsKeyValue__nin')]
        [string[]]$CloudTagsKeyValueNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Cloud', 'Identity', 'Network', 'Endpoint', 'Network Discovery')]
        [string[]]$Surfaces,

        [Parameter(Mandatory = $false)]
        [Alias('objectCount__nin')]
        [int64[]]$ObjectCountNin,

        [Parameter(Mandatory = $false)]
        [string[]]$OnPremisesDomainName,

        [Parameter(Mandatory = $false)]
        [string[]]$Forest,

        [Parameter(Mandatory = $false)]
        [Alias('k8sResourceId__contains')]
        [string[]]$K8sResourceIdContains,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentPendingActions,

        [Parameter(Mandatory = $false)]
        [Alias('osNameVersion__nin')]
        [string[]]$OsNameVersionNin,

        [Parameter(Mandatory = $false)]
        [string[]]$SerialNumber,

        [Parameter(Mandatory = $false)]
        [Alias('missingCoverage__nin')]
        [ValidateSet('CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR')]
        [string[]]$MissingCoverageNin,

        [Parameter(Mandatory = $false)]
        [Alias('assetStatus__nin')]
        [ValidateSet('Active', 'Inactive')]
        [string[]]$AssetStatusNin,

        [Parameter(Mandatory = $false)]
        [Alias('lastActiveDt__between')]
        [string]$LastActiveDtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('state__contains')]
        [string[]]$StateContains,

        [Parameter(Mandatory = $false)]
        [string[]]$DetectedFromSite,

        [Parameter(Mandatory = $false)]
        [Alias('identityAd__contains')]
        [string[]]$IdentityAdContains,

        [Parameter(Mandatory = $false)]
        [Alias('onPremisesUserPrincipalName__contains')]
        [string[]]$OnPremisesUserPrincipalNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentInstallerType,

        [Parameter(Mandatory = $false)]
        [Alias('legacy_identity_policy_name__contains')]
        [string[]]$LegacyIdentityPolicyNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OnPremisesSecurityIdentifier,

        [Parameter(Mandatory = $false)]
        [bool[]]$Privileged,

        [Parameter(Mandatory = $false)]
        [string[]]$EppUnsupportedUnknown,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentDiskMetricsVolumeType,

        [Parameter(Mandatory = $false)]
        [bool[]]$PasswordNeverExpire,

        [Parameter(Mandatory = $false)]
        [Alias('region__contains')]
        [string[]]$RegionContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentHealthStatus__nin')]
        [string[]]$AgentHealthStatusNin,

        [Parameter(Mandatory = $false)]
        [Alias('agentRangerVersion__nin')]
        [string[]]$AgentRangerVersionNin,

        [Parameter(Mandatory = $false)]
        [Alias('deviceReview__nin')]
        [ValidateSet('Not Reviewed', 'Under Analysis', 'Not Trusted', 'Allowed', '')]
        [string[]]$DeviceReviewNin,

        [Parameter(Mandatory = $false)]
        [string[]]$ThreatDetectionPolicyStatus,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudProviderAccountName,

        [Parameter(Mandatory = $false)]
        [Alias('rangerTagKeyValue__contains')]
        [string[]]$RangerTagKeyValueContains,

        [Parameter(Mandatory = $false)]
        [bool[]]$Deleted,

        [Parameter(Mandatory = $false)]
        [string[]]$SecurityEnabled,

        [Parameter(Mandatory = $false)]
        [Alias('assetContactEmail__nin')]
        [string[]]$AssetContactEmailNin,

        [Parameter(Mandatory = $false)]
        [string[]]$OnPremisesSyncEnabled,

        [Parameter(Mandatory = $false)]
        [Alias('agentDiskMetricsFreePercentage__lte')]
        [double]$AgentDiskMetricsFreePercentageLte,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNode__contains')]
        [string[]]$K8sNodeContains,

        [Parameter(Mandatory = $false)]
        [string[]]$AlertSeverity,

        [Parameter(Mandatory = $false)]
        [Alias('mail__contains')]
        [string[]]$MailContains,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudTagsKeyValue,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNode__nin')]
        [string[]]$K8sNodeNin,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [Alias('serialNumber__nin')]
        [string[]]$SerialNumberNin,

        [Parameter(Mandatory = $false)]
        [bool[]]$AgentDecommissioned,

        [Parameter(Mandatory = $false)]
        [Alias('agentSubscribeOnDt__between')]
        [string]$AgentSubscribeOnDtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('onPremisesDistinguishedName__contains')]
        [string[]]$OnPremisesDistinguishedNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('expirationTime__between')]
        [string[]]$ExpirationTimeBetween,

        [Parameter(Mandatory = $false)]
        [Alias('domain__contains')]
        [string[]]$DomainContains,

        [Parameter(Mandatory = $false)]
        [Alias('osNameVersion__contains')]
        [string[]]$OsNameVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('resourceType__nin')]
        [ValidateSet('Access Control and Surveillance System', 'Access Point', 'AD Certificate', 'AD Certificate Authority', 'AD Certificate Template', 'AD Containers', 'AD DNS Zone', 'AD Domain', 'AD GPO', 'AD Group', 'AD OU', 'AD Security Principals', 'AD Service Account', 'AD User', 'Alarm', 'Alibaba Account', 'Alibaba Action Trail', 'Alibaba Anti DDOS Domain Log Status', 'Alibaba Application Load Balancer', 'Alibaba Application Load Balancer Listener', 'Alibaba Auto Scaling Configuration', 'Alibaba Auto Scaling Group', 'Alibaba Auto Scaling Image', 'Alibaba Bucket', 'Alibaba Bucket Policy', 'Alibaba Container Registry', 'Alibaba Container Repository', 'Alibaba ECS Disk', 'Alibaba ECS Instance', 'Alibaba ECS Network Interface', 'Alibaba Folder', 'Alibaba Kubernetes Cluster', 'Alibaba Management', 'Alibaba Network Load Balancer', 'Alibaba Network Load Balancer Listener', 'Alibaba RAM Access Key', 'Alibaba RAM Group', 'Alibaba RAM Password Policy', 'Alibaba RAM Policy', 'Alibaba RAM Role', 'Alibaba RAM User', 'Alibaba RDS Instance', 'Alibaba Security Center Agent Status', 'Alibaba Security Center Antivirus Config', 'Alibaba Security Center Vulnerability Config', 'Alibaba Security Center WebShell Configuration', 'Alibaba Security Group', 'Alibaba Server Load Balancer', 'Alibaba Server Load Balancer Listener', 'Alibaba VPC', 'Alibaba VPC Flow Log', 'Alibaba Web Application Firewall Domain Log Status', 'Amplifier', 'AV Solution', 'AWS Access Analyzer', 'AWS Account', 'AWS ACM Certificate', 'AWS API Gateway API', 'AWS API Gateway API Stage', 'AWS API Gateway Client Certificate', 'AWS API Gateway Domain', 'AWS API Gateway Rest API', 'AWS API Gateway Rest API Resource', 'AWS API Gateway Rest API Stage', 'AWS API Gateway Rest Domain', 'AWS Athena WorkGroup', 'AWS AutoScaling Launch Configuration', 'AWS Auto Scaling Group', 'AWS Backup Vault', 'AWS Bedrock Agent', 'AWS Bedrock Agent Version', 'AWS Bedrock Batch Inference Job', 'AWS Bedrock Custom Model', 'AWS Bedrock Guardrail', 'AWS Bedrock Knowledge Base', 'AWS Bedrock Knowledge Base Data Source', 'AWS Bedrock Model Customization Job', 'AWS Bedrock Model Invocation Logging Config', 'AWS Bedrock Prompt', 'AWS Bedrock Prompt Flows', 'AWS Budgets', 'AWS Classic Load Balancer', 'AWS CloudFormation Stack', 'AWS CloudFront Distribution', 'AWS CloudFront Distribution Origin', 'AWS CloudTrail Event Selectors', 'AWS CloudTrail Trail', 'AWS CloudWatch Alarm', 'AWS CloudWatch Log Group', 'AWS CloudWatch Metric Filter', 'AWS Config Recorder', 'AWS Config Recorder Status', 'AWS Container Registry ECR', 'AWS Container Repository', 'AWS Cost Explorer', 'AWS DAX Cluster', 'AWS DMS Certificate', 'AWS DMS Replication Instance', 'AWS Document DB Cluster', 'AWS Document DB SnapShot Cluster', 'AWS DynamoDB Backup', 'AWS DynamoDB Table', 'AWS EBS Snapshot', 'AWS EBS Volume', 'AWS EBS Volume Encryption Account Setting', 'AWS ECS Cluster', 'AWS ECS Container', 'AWS ECS Service', 'AWS ECS Task', 'AWS ECS Task Definition', 'AWS ECS Node', 'AWS EC2 Elastic IP', 'AWS EC2 Instance', 'AWS EC2 Key Pair', 'AWS EC2 Network Interface', 'AWS EC2 Security Group', 'AWS Egress Only Internet Gateways', 'AWS Elasticsearch Domain', 'AWS Elastic BeanStalk Configuration Setting', 'AWS Elastic BeanStalk Environment', 'AWS Elastic Cache Cluster', 'AWS Elastic File System', 'AWS Elastic Load Balancer', 'AWS Elastic Load Balancer Listener', 'AWS Elastic Loadbalancer Listener Rule', 'AWS ELBv2 Target Group', 'AWS ELBv2 Target Group Health', 'AWS EMR Cluster', 'AWS EMR Cluster Security Configuration', 'AWS FSx File System', 'AWS Fargate Profile', 'AWS Glue Database', 'AWS Glue Security Configuration', 'AWS IAM Account Summary', 'AWS IAM Group', 'AWS IAM Inline Policy', 'AWS IAM Password Policy', 'AWS IAM Permission Boundary', 'AWS IAM Policy', 'AWS IAM Role', 'AWS IAM Server Certificate', 'AWS IAM User', 'AWS IAM User Access Key', 'AWS IAM User SSH Key', 'AWS IAM Virtual MFA Device', 'AWS Identity Center Group', 'AWS Identity Center Instance', 'AWS Identity Center User', 'AWS Kafka Cluster', 'AWS Kinesis Firehose Stream', 'AWS Kinesis Stream', 'AWS Kubernetes Cluster EKS', 'AWS KMS Key', 'AWS KMS Key Policy', 'AWS Lambda Function', 'AWS Lambda Layer', 'AWS Lightsail Bucket', 'AWS Lightsail Database', 'AWS Lightsail Instance', 'AWS Lightsail Instance Alarm', 'AWS Lightsail Load Balancers', 'AWS Machine Image', 'AWS MemoryDB Cluster', 'AWS MQ Broker', 'AWS MWAA Environment', 'AWS Neptune DB Cluster', 'AWS Neptune DB Cluster Parameter Group', 'AWS OpenSearch Domain', 'AWS Organization', 'AWS Organizational Unit', 'AWS Permission Set', 'AWS RDS Cluster', 'AWS RDS Cluster Parameter', 'AWS RDS Cluster Snapshot', 'AWS RDS Instance', 'AWS RDS Parameter', 'AWS RDS Snapshot', 'AWS Redshift Cluster', 'AWS Redshift Cluster Parameter', 'AWS Redshift Reserved Node', 'AWS Root Organizational Unit', 'AWS Route53 Domain', 'AWS Route53 Record Value', 'AWS S3 Bucket', 'AWS SageMaker Compilation Jobs', 'AWS SageMaker Endpoint', 'AWS SageMaker Endpoint Config', 'AWS SageMaker Hyper Parameter Tuning Job', 'AWS SageMaker Inference Recommender', 'AWS SageMaker Instance', 'AWS SageMaker Labeling Job', 'AWS SageMaker Model', 'AWS SageMaker Model Package', 'AWS SageMaker Processing Jobs', 'AWS SageMaker Shadow Test', 'AWS SageMaker Training Job', 'AWS SageMaker Transformation Jobs', 'AWS Secrets Manager', 'AWS SNS Topic', 'AWS SQS Queue', 'AWS Shield Emergency Contact', 'AWS Shield Protection', 'AWS Shield Subscription', 'AWS SSM Association', 'AWS SSM Instance Information', 'AWS SSM Parameter', 'AWS Transfer Server', 'AWS Trusted Advisor', 'AWS Virtual Private Cloud', 'AWS VPC Accepter Peering Connection', 'AWS VPC Endpoint', 'AWS VPC Flow Log', 'AWS VPC Internet Gateway', 'AWS VPC NAT Gateway', 'AWS VPC Network ACL', 'AWS VPC Peering Connection', 'AWS VPC Requester Peering Connection', 'AWS VPC Route Table', 'AWS VPC Subnet', 'AWS VPC Transit Gateway', 'AWS VPN Connection', 'AWS VPN Gateway', 'AWS WAF ACL', 'AWS WAF Regional', 'AWS WorkSpaces Directory', 'AWS WorkSpaces Group', 'AWS WorkSpaces Space', 'AWS XRay Encryption Config', 'Azure Activity Log Alert', 'Azure Advisor', 'Azure AI Content Filter Policy', 'Azure AI Custom Vision Service', 'Azure AI Deployment', 'Azure AI Face API Service', 'Azure AI Service', 'Azure AI Service Multi Account', 'Azure AI Speech Service', 'Azure AI Translator Service', 'Azure All Activity Log Alert', 'Azure All Defender For Cloud Pricing Configurations', 'Azure All Defender For Cloud Settings', 'Azure Api Management Named Value', 'Azure Api Management Service', 'Azure Api Management Service Backend', 'Azure Api Management Service Portal Setting', 'Azure App Configuration Store', 'Azure Application Gateway', 'Azure Application Gateway Web Application Firewall Policy', 'Azure App Registration', 'Azure App Service Certificate', 'Azure App Service Plan', 'Azure App Service Web App', 'Azure App Service Web App Auth Settings', 'Azure App Service Web App Configuration', 'Azure App Service Web App Slot', 'Azure Authorization Policy', 'Azure Automation Account', 'Azure Automation Account Variable', 'Azure Backend Address Pool', 'Azure Blob Container', 'Azure Blob Service', 'Azure Bot Service', 'Azure CDN Endpoint', 'Azure CDN Profile', 'Azure Classic Front Door', 'Azure Computer Vision Service', 'Azure Container Instance', 'Azure Container App', 'Azure Container Registry', 'Azure Container Repository', 'Azure Content Safety Service', 'Azure Cosmos DB Account', 'Azure Cosmos DB Account Advanced Threat Protection', 'Azure Cost Management and Billing', 'Azure Data Factory', 'Azure Data Factory Integration Runtime', 'Azure Data Factory Linked Service', 'Azure Defender For Cloud Auto Provisioning Setting', 'Azure Defender For Cloud Pricing Configurations', 'Azure Defender For Cloud Settings', 'Azure Diagnostic Setting', 'Azure Directory Role Definition', 'Azure Directory Role Assignment', 'Azure Disk', 'Azure DNS Record Set', 'Azure DNS Record Value', 'Azure DNS Zone', 'Azure Document Intelligence', 'Azure Frontend IP Configuration', 'Azure Front Door Web Application Firewall Policy', 'Azure Health Insights', 'Azure Health Probe', 'Azure IAM Custom Role', 'Azure IAM Role', 'Azure Identity', 'Azure Immersive Reader Service', 'Azure Inbound NAT Rule', 'Azure Key Vault', 'Azure Key Vault Certificate', 'Azure Key Vault Key', 'Azure Key Vault Secret', 'Azure Kubernetes Cluster AKS', 'Azure Kubernetes Cluster Upgrade Profile', 'Azure Language Service', 'Azure Load Balancer', 'Azure Load Balancing Rule', 'Azure Log Profile', 'Azure Machine Learning Workspace', 'Azure Management Group', 'Azure MariaDB Server Security Policy', 'Azure Maria DB Server', 'Azure MySQL Database', 'Azure MySQL Flexible Server', 'Azure MySQL Flexible Server Firewall Rule', 'Azure MySQL Server', 'Azure MySQL Server Firewall Rule', 'Azure MySQL Server Security Alert Policy', 'Azure NAT Gateway', 'Azure Network Interface', 'Azure Network Security Group', 'Azure Network Watcher', 'Azure Network Watcher Flow Log', 'Azure OpenAI Account', 'Azure Outbound Rule', 'Azure Postgres Database', 'Azure Postgres Flexible Server', 'Azure Postgres Flexible Server All Parameters', 'Azure Postgres Flexible Server Firewall Rule', 'Azure Postgres Flexible Server Parameter', 'Azure Postgres Server', 'Azure Postgres Server All Parameters', 'Azure Postgres Server Firewall Rule', 'Azure Postgres Server Parameter', 'Azure Postgres Server Security Alert Policy', 'Azure Private Endpoint', 'Azure Private Endpoint Connection', 'Azure Private Link', 'Azure Public IP Address', 'Azure Queue', 'Azure Redis Cache', 'Azure Resource Group', 'Azure Role Assignment', 'Azure Route Table', 'Azure Scale Set Virtual Machine', 'Azure Scale Set Virtual Machine Extension', 'Azure Security Contact', 'Azure Security Rule', 'Azure Service Principal', 'Azure SQL Advanced Threat Protection Setting', 'Azure SQL Blob Auditing Policy', 'Azure SQL Database', 'Azure SQL Database Blob Auditing Policy', 'Azure SQL Database Security Alert Policy', 'Azure SQL Managed Instance', 'Azure SQL Managed Instance Security Alert', 'Azure SQL Managed Instance vulnerability assessment', 'Azure SQL Server', 'Azure SQL Server Blob Auditing Policy', 'Azure SQL Server ENCRYPTION Protector', 'Azure SQL Server Firewall Rule', 'Azure SQL Server Vulnerability assessment', 'Azure SQL Vulnerability assessment setting', 'Azure Static Web App', 'Azure Storage Account', 'Azure Storage Account Blob All Diagnostic Setting', 'Azure Storage Account Queue All Diagnostic Setting', 'Azure Storage Account Table', 'Azure Storage Account Table All Diagnostic Setting', 'Azure Subnet', 'Azure Subscription', 'Azure Subscription Geolocations', 'Azure Synapse Sql Pool', 'Azure Synapse Sql Pool Vulnerability Assessment', 'Azure Synapse Workspace', 'Azure Synapse Workspace Sql Server Tls Setting', 'Azure Tenant', 'Azure Traffic Manager', 'Azure User', 'Azure User Group', 'Azure User Registration Details', 'Azure Virtual Machine', 'Azure Virtual Machine Extension', 'Azure Virtual Machine Scale Set', 'Azure Virtual Network', 'Azure Virtual Network Gateway', 'Camera', 'Cameras and Vision Platforms', 'Car Multimedia', 'Clocks and NTP Servers', 'Cloud Endpoint', 'Cloud NAT', 'Cloud Router', 'Conferencing Solution', 'Container Image', 'Container Image Tag', 'Container Registry', 'Container Repository', 'Copier', 'Developer Repository', 'DigitalOcean App', 'DigitalOcean CDN Endpoint', 'DigitalOcean Container Registry', 'DigitalOcean Container Repository', 'DigitalOcean Database', 'DigitalOcean Database Cluster', 'DigitalOcean Database User', 'DigitalOcean Domain', 'DigitalOcean Domain Record', 'DigitalOcean Domain Record Value', 'DigitalOcean Droplet', 'DigitalOcean Droplet Backup', 'DigitalOcean Droplet Snapshot', 'DigitalOcean Firewall', 'DigitalOcean Kubernetes Cluster', 'DigitalOcean Kubernetes Node', 'DigitalOcean Kubernetes Node Pool', 'DigitalOcean Load Balancer', 'DigitalOcean Reserved IP', 'DigitalOcean SSH Key', 'DigitalOcean Volume', 'DigitalOcean Volume Snapshot', 'DigitalOcean VPC', 'Dynamic Admission Controller', 'Doorbell', 'DVR', 'eBook', 'Embedded', 'Enterprise IoT', 'Entra ID Group', 'Entra ID User', 'Extender', 'External DNS Hosted Zone', 'External DNS Name', 'External DNS Value', 'Fire Detection and Access Control', 'Gaming Console', 'Gateway', 'GCP API Key', 'GCP Artifact Registry', 'GCP Artifact Repository', 'GCP BigQuery Dataset', 'GCP Bigtable Instance', 'GCP Bigtable Instance Cluster', 'GCP Cloud Armor Security Policy', 'GCP Cloud Deploy Delivery Pipeline', 'GCP Cloud Deploy Target', 'GCP Cloud Function', 'GCP Cloud Run Job', 'GCP Cloud Run Revision', 'GCP Cloud Run Service', 'GCP Cloud Storage', 'GCP Composer Environment', 'GCP Compute Auto Scaler', 'GCP Compute Disk', 'GCP Compute Image', 'GCP Compute Instance', 'GCP Compute Instance Group', 'GCP Compute Instance Group Manager', 'GCP Compute Instance Template', 'GCP Compute Snapshot', 'GCP Container Registry', 'GCP Container Repository', 'GCP Data Fusion Instance', 'GCP Dataflow Job', 'GCP Dataplex Lake', 'GCP Dataplex Lake Zone', 'GCP Dataproc Cluster', 'GCP Deployment Manager Deployment', 'GCP Deployment Manifest', 'GCP DNS Policy', 'GCP DNS Record Set', 'GCP DNS Record Value', 'GCP DNS Zone', 'GCP Filestore Backup', 'GCP Filestore Instance', 'GCP Filestore Instance Snapshot', 'GCP Firestore Database', 'GCP Folder', 'GCP IAM Group', 'GCP IAM Member', 'GCP IAM Role', 'GCP IAM Role Assignment', 'GCP IAM Service Account', 'GCP IAM Service Account Key', 'GCP KMS Crypto Key', 'GCP KMS Key Ring', 'GCP Kubernetes Cluster GKE', 'GCP Kubernetes Engine Node Pool', 'GCP Load Balancer Backend Bucket', 'GCP Load Balancer Backend Service', 'GCP Load Balancer Forwarding Rule', 'GCP Load Balancer SSL Policy', 'GCP Load Balancer Target HTTPS Proxy', 'GCP Load Balancer Target HTTP Proxy', 'GCP Load Balancer URL Map', 'GCP Logging Sink', 'GCP MemoryStore Memcached Instance', 'GCP MemoryStore Redis Instance', 'GCP Organization', 'GCP Project', 'GCP Pub Sub Subscription', 'GCP Pub Sub Topic', 'GCP Secret Manager Secret', 'GCP Spanner Database', 'GCP Spanner Instance', 'GCP Spanner Instance Backup', 'GCP Spanner Instance Config', 'GCP SQL Instance', 'GCP SQL User', 'GCP Vertex AI Batch Prediction', 'GCP Vertex AI Custom Jobs', 'GCP Vertex AI Dataset', 'GCP Vertex AI Deployment Resource Pool', 'GCP Vertex AI Endpoint', 'GCP Vertex AI Hyper Parameter Tuning Jobs', 'GCP Vertex AI Metadata', 'GCP Vertex AI Models Registry', 'GCP Vertex AI Notebook Instance', 'GCP Vertex AI Persistent Resources', 'GCP Vertex AI Tensorboard Instance', 'GCP Vertex AI Training Pipeline', 'GCP Vertex AI Vector Search Indexes', 'GCP Vertex AI Vector Search Index Endpoint', 'GCP VPC Firewall', 'GCP VPC Firewall Network Tag', 'GCP VPC Network', 'GCP VPC Sub Network', 'Google Cloud Billing', 'Google Cloud Cost Management', 'Google Cloud Recommender', 'Google My Drive', 'Google Shared Drive', 'Health Monitor', 'Home Assistant', 'Home Hub', 'Hub', 'ID Card Printer', 'IP Phone', 'Kubernetes Cluster Role', 'Kubernetes Cluster Role Binding', 'Kubernetes Config Map', 'Kubernetes CronJob', 'Kubernetes Daemon Set', 'Kubernetes Deployment', 'Kubernetes Group', 'Kubernetes Job', 'Kubernetes Namespace', 'Kubernetes Network Policy', 'Kubernetes Persistent Volume', 'Kubernetes Replica Set', 'Kubernetes Role', 'Kubernetes Role Binding', 'Kubernetes Secret', 'Kubernetes Service', 'Kubernetes Service Account', 'Kubernetes Stateful Set', 'Kubernetes User', 'Kubernetes Volume', 'Kubernetes Node', 'K8s Cluster Node', 'K8s Pod', 'Lighting Solution', 'Light Bulb', 'Light Controller', 'Linux desktop', 'Linux laptop', 'Linux Server', 'Linux workstation', 'macOS desktop', 'macOS laptop', 'macOS Server', 'macOS workstation', 'Mesh', 'Microsoft 365 OneDrive', 'Mobile', 'NAS', 'Network Device', 'Network Storage', 'Okta User', 'Okta Group', 'Oracle Compartment', 'Oracle Tenant', 'Oracle Artifact', 'Oracle Artifact Repository', 'Oracle Authentication Policy', 'Oracle Block Volume', 'Oracle Block Volume Backup', 'Oracle Boot Volume', 'Oracle Boot Volume Backup', 'Oracle Bucket', 'Oracle Cloud Guard Config', 'Oracle Compute Instance', 'Oracle Container Registry', 'Oracle Container Repository', 'Oracle Customer Secret Key', 'Oracle Database', 'Oracle Database Home', 'Oracle DNS Zone', 'Oracle Event Rule', 'Oracle File System', 'Oracle File System Export', 'Oracle File System Export Options', 'Oracle Group', 'Oracle IAM Role', 'Oracle Instance Pool', 'Oracle Kubernetes Cluster', 'Oracle Kubernetes Node Pool', 'Oracle Load Balancer', 'Oracle Log', 'Oracle Log Group', 'Oracle Network Load Balancer', 'Oracle Network Security Group', 'Oracle Policy', 'Oracle Reserved IP', 'Oracle Security List', 'Oracle Subnet', 'Oracle User', 'Oracle User API Key', 'Oracle User Auth Token', 'Oracle VCN', 'Oracle VNIC', 'Oracle VNIC Attachment', 'Oracle Volume Backup Policy', 'Oracle Zone Record', 'Oracle Zone Record Value', 'Organization Repository', 'Ping ID User', 'Ping ID Group', 'Phone Adapter', 'Physical Server', 'POS solutions', 'Printer', 'Radio', 'Receiver', 'Repository', 'Router', 'Safety, Security and Communication System', 'Security', 'Self Managed Kubernetes Cluster', 'Server Infrastructure', 'Set Top Boxes', 'Smart Home', 'Smart Office', 'Smart Plug', 'Smart TV', 'Smart Watch', 'Snowflake Database', 'Solar Energy Solution', 'Speaker', 'Static Admission Controller', 'Storage', 'Streamer', 'Subnet', 'Surveillance System', 'Switch', 'Tablet', 'Touchscreens and control System', 'TV Tuner', 'Unknown Device', 'Unknown Server', 'Unknown workstation', 'UPS', 'User', 'Vacuum', 'Video', 'Virtual Desktop Interface', 'Virtual Network Peering', 'Virtual Server', 'Water Control', 'Windows desktop', 'Windows laptop', 'Windows Server', 'Windows workstation')]
        [string[]]$ResourceTypeNin,

        [Parameter(Mandatory = $false)]
        [string[]]$Names,

        [Parameter(Mandatory = $false)]
        [Alias('gatewayMacs__contains')]
        [string[]]$GatewayMacsContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OnPremisesDistinguishedName,

        [Parameter(Mandatory = $false)]
        [string[]]$Cn,

        [Parameter(Mandatory = $false)]
        [Alias('agentCustomerIdentifier__contains')]
        [string[]]$AgentCustomerIdentifierContains,

        [Parameter(Mandatory = $false)]
        [Alias('os__nin')]
        [string[]]$OsNin,

        [Parameter(Mandatory = $false)]
        [Alias('k8sCluster__nin')]
        [string[]]$K8sClusterNin,

        [Parameter(Mandatory = $false)]
        [Alias('cn__contains')]
        [string[]]$CnContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OnPremisesUserPrincipalName,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNamespace__contains')]
        [string[]]$K8sNamespaceContains,

        [Parameter(Mandatory = $false)]
        [Alias('cn__nin')]
        [string[]]$CnNin,

        [Parameter(Mandatory = $false)]
        [Alias('manufacturer__contains')]
        [string[]]$ManufacturerContains,

        [Parameter(Mandatory = $false)]
        [Alias('onPremisesDomainName__contains')]
        [string[]]$OnPremisesDomainNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sResourceId,

        [Parameter(Mandatory = $false)]
        [Alias('lastLogonTime__between')]
        [string]$LastLogonTimeBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$UdpPorts,

        [Parameter(Mandatory = $false)]
        [string[]]$AssetContactEmail,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Unresolved Alerts', 'High Value')]
        [string[]]$RiskFactors,

        [Parameter(Mandatory = $false)]
        [Alias('objectClass__nin')]
        [string[]]$ObjectClassNin,

        [Parameter(Mandatory = $false)]
        [Alias('agentFullDiskScanDt__between')]
        [string]$AgentFullDiskScanDtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('k8sLabelsUnifiedKey__contains')]
        [string[]]$K8sLabelsUnifiedKeyContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentAntiTamperingStatus__nin')]
        [string[]]$AgentAntiTamperingStatusNin,

        [Parameter(Mandatory = $false)]
        [int64[]]$ObjectCount,

        [Parameter(Mandatory = $false)]
        [string[]]$AssetEnvironment,

        [Parameter(Mandatory = $false)]
        [string[]]$OsFamily,

        [Parameter(Mandatory = $false)]
        [Alias('identityAdUser__contains')]
        [string[]]$IdentityAdUserContains,

        [Parameter(Mandatory = $false)]
        [Alias('entraidGroupType__nin')]
        [string[]]$EntraidGroupTypeNin,

        [Parameter(Mandatory = $false)]
        [string[]]$GivenName,

        [Parameter(Mandatory = $false)]
        [Alias('forest__nin')]
        [string[]]$ForestNin,

        [Parameter(Mandatory = $false)]
        [Alias('surfaces__nin')]
        [ValidateSet('Cloud', 'Identity', 'Network', 'Endpoint', 'Network Discovery')]
        [string[]]$SurfacesNin,

        [Parameter(Mandatory = $false)]
        [bool[]]$AdsEnabled,

        [Parameter(Mandatory = $false)]
        [Alias('rangerTagsKey__nin')]
        [string[]]$RangerTagsKeyNin,

        [Parameter(Mandatory = $false)]
        [string[]]$EncryptionType,

        [Parameter(Mandatory = $false)]
        [Alias('onPremisesSecurityIdentifier__contains')]
        [string[]]$OnPremisesSecurityIdentifierContains,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentLocation,

        [Parameter(Mandatory = $false)]
        [Alias('agentPendingActions__nin')]
        [string[]]$AgentPendingActionsNin,

        [Parameter(Mandatory = $false)]
        [Alias('id__in')]
        [string[]]$IdIn,

        [Parameter(Mandatory = $false)]
        [bool[]]$AgentUninstalled,

        [Parameter(Mandatory = $false)]
        [string[]]$ProxyAddresses,

        [Parameter(Mandatory = $false)]
        [Alias('cloudTagsKeyValue__contains')]
        [string[]]$CloudTagsKeyValueContains,

        [Parameter(Mandatory = $false)]
        [Alias('resourceType__contains')]
        [string[]]$ResourceTypeContains,

        [Parameter(Mandatory = $false)]
        [Alias('memoryReadable__nin')]
        [string[]]$MemoryReadableNin,

        [Parameter(Mandatory = $false)]
        [Alias('k8sLabelsUnifiedKeyValue__contains')]
        [string[]]$K8sLabelsUnifiedKeyValueContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentUuid__contains')]
        [string[]]$AgentUuidContains,

        [Parameter(Mandatory = $false)]
        [string[]]$TagsKeyValue,

        [Parameter(Mandatory = $false)]
        [Alias('k8sCluster__contains')]
        [string[]]$K8sClusterContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderOrganizationUnit__contains')]
        [string[]]$CloudProviderOrganizationUnitContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('critical', 'high', 'medium', 'low', '--')]
        [string[]]$AssetCriticality,

        [Parameter(Mandatory = $false)]
        [string[]]$RangerTagsKeyValue,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderOrganization__contains')]
        [string[]]$CloudProviderOrganizationContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentLocationAwareness__contains')]
        [string[]]$AgentLocationAwarenessContains,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsDcServer,

        [Parameter(Mandatory = $false)]
        [Alias('samAccountName__nin')]
        [string[]]$SamAccountNameNin,

        [Parameter(Mandatory = $false)]
        [Alias('identityAdUserDistinguishedName__contains')]
        [string[]]$IdentityAdUserDistinguishedNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('objectSid__contains')]
        [string[]]$ObjectSidContains,

        [Parameter(Mandatory = $false)]
        [string[]]$JobTitle,

        [Parameter(Mandatory = $false)]
        [Alias('groupType__nin')]
        [int64[]]$GroupTypeNin,

        [Parameter(Mandatory = $false)]
        [Alias('osFamily__nin')]
        [string[]]$OsFamilyNin,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentOperationalState,

        [Parameter(Mandatory = $false)]
        [int64[]]$UserAccountControl,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentNetworkStatus,

        [Parameter(Mandatory = $false)]
        [string[]]$AgeGroup,

        [Parameter(Mandatory = $false)]
        [Alias('macAddresses__contains')]
        [string[]]$MacAddressesContains,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sCluster,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentVssServiceStatus,

        [Parameter(Mandatory = $false)]
        [Alias('proxyAddresses__contains')]
        [string[]]$ProxyAddressesContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentRangerStatus__nin')]
        [string[]]$AgentRangerStatusNin,

        [Parameter(Mandatory = $false)]
        [Alias('objectGuid__contains')]
        [string[]]$ObjectGuidContains,

        [Parameter(Mandatory = $false)]
        [Alias('detectedFromSite__nin')]
        [string[]]$DetectedFromSiteNin,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sAnnotationsUnifiedKey__contains')]
        [string[]]$K8sAnnotationsUnifiedKeyContains,

        [Parameter(Mandatory = $false)]
        [string[]]$ApplicationName,

        [Parameter(Mandatory = $false)]
        [Alias('threatDetectionStatus__contains')]
        [string[]]$ThreatDetectionStatusContains,

        [Parameter(Mandatory = $false)]
        [Alias('firstSeenDt__between')]
        [string]$FirstSeenDtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('lastUpdateDt__between')]
        [string]$LastUpdateDtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('lockOutTime__between')]
        [string]$LockOutTimeBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sNode,

        [Parameter(Mandatory = $false)]
        [bool[]]$AgentPendingUninstall,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentAntiTamperingStatus,

        [Parameter(Mandatory = $false)]
        [Alias('discoveryMethods__nin')]
        [string[]]$DiscoveryMethodsNin,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderAccountId__nin')]
        [string[]]$CloudProviderAccountIdNin,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sClusterId,

        [Parameter(Mandatory = $false)]
        [Alias('agentVssServiceStatus__nin')]
        [string[]]$AgentVssServiceStatusNin,

        [Parameter(Mandatory = $false)]
        [Alias('agentVssLastSnapshotDt__between')]
        [string]$AgentVssLastSnapshotDtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('agentAgentVersion__nin')]
        [string[]]$AgentAgentVersionNin,

        [Parameter(Mandatory = $false)]
        [bool[]]$AgentHasLocalConfig,

        [Parameter(Mandatory = $false)]
        [Alias('allTagsKey__nexists')]
        [string[]]$AllTagsKeyNexists,

        [Parameter(Mandatory = $false)]
        [Alias('agentMissingPermissions__nin')]
        [string[]]$AgentMissingPermissionsNin,

        [Parameter(Mandatory = $false)]
        [bool[]]$AgentPendingUpgrade,

        [Parameter(Mandatory = $false)]
        [string[]]$Manufacturer,

        [Parameter(Mandatory = $false)]
        [Alias('servicePrincipalName__contains')]
        [string[]]$ServicePrincipalNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentVssRollbackStatus,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [Alias('deletedTime__between')]
        [string[]]$DeletedTimeBetween,

        [Parameter(Mandatory = $false)]
        [Alias('s1UpdatedAt__between')]
        [string]$S1UpdatedAtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('agentInstallerType__nin')]
        [string[]]$AgentInstallerTypeNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Access Control and Surveillance System', 'Access Point', 'AD Certificate', 'AD Certificate Authority', 'AD Certificate Template', 'AD Containers', 'AD DNS Zone', 'AD Domain', 'AD GPO', 'AD Group', 'AD OU', 'AD Security Principals', 'AD Service Account', 'AD User', 'Alarm', 'Alibaba Account', 'Alibaba Action Trail', 'Alibaba Anti DDOS Domain Log Status', 'Alibaba Application Load Balancer', 'Alibaba Application Load Balancer Listener', 'Alibaba Auto Scaling Configuration', 'Alibaba Auto Scaling Group', 'Alibaba Auto Scaling Image', 'Alibaba Bucket', 'Alibaba Bucket Policy', 'Alibaba Container Registry', 'Alibaba Container Repository', 'Alibaba ECS Disk', 'Alibaba ECS Instance', 'Alibaba ECS Network Interface', 'Alibaba Folder', 'Alibaba Kubernetes Cluster', 'Alibaba Management', 'Alibaba Network Load Balancer', 'Alibaba Network Load Balancer Listener', 'Alibaba RAM Access Key', 'Alibaba RAM Group', 'Alibaba RAM Password Policy', 'Alibaba RAM Policy', 'Alibaba RAM Role', 'Alibaba RAM User', 'Alibaba RDS Instance', 'Alibaba Security Center Agent Status', 'Alibaba Security Center Antivirus Config', 'Alibaba Security Center Vulnerability Config', 'Alibaba Security Center WebShell Configuration', 'Alibaba Security Group', 'Alibaba Server Load Balancer', 'Alibaba Server Load Balancer Listener', 'Alibaba VPC', 'Alibaba VPC Flow Log', 'Alibaba Web Application Firewall Domain Log Status', 'Amplifier', 'AV Solution', 'AWS Access Analyzer', 'AWS Account', 'AWS ACM Certificate', 'AWS API Gateway API', 'AWS API Gateway API Stage', 'AWS API Gateway Client Certificate', 'AWS API Gateway Domain', 'AWS API Gateway Rest API', 'AWS API Gateway Rest API Resource', 'AWS API Gateway Rest API Stage', 'AWS API Gateway Rest Domain', 'AWS Athena WorkGroup', 'AWS AutoScaling Launch Configuration', 'AWS Auto Scaling Group', 'AWS Backup Vault', 'AWS Bedrock Agent', 'AWS Bedrock Agent Version', 'AWS Bedrock Batch Inference Job', 'AWS Bedrock Custom Model', 'AWS Bedrock Guardrail', 'AWS Bedrock Knowledge Base', 'AWS Bedrock Knowledge Base Data Source', 'AWS Bedrock Model Customization Job', 'AWS Bedrock Model Invocation Logging Config', 'AWS Bedrock Prompt', 'AWS Bedrock Prompt Flows', 'AWS Budgets', 'AWS Classic Load Balancer', 'AWS CloudFormation Stack', 'AWS CloudFront Distribution', 'AWS CloudFront Distribution Origin', 'AWS CloudTrail Event Selectors', 'AWS CloudTrail Trail', 'AWS CloudWatch Alarm', 'AWS CloudWatch Log Group', 'AWS CloudWatch Metric Filter', 'AWS Config Recorder', 'AWS Config Recorder Status', 'AWS Container Registry ECR', 'AWS Container Repository', 'AWS Cost Explorer', 'AWS DAX Cluster', 'AWS DMS Certificate', 'AWS DMS Replication Instance', 'AWS Document DB Cluster', 'AWS Document DB SnapShot Cluster', 'AWS DynamoDB Backup', 'AWS DynamoDB Table', 'AWS EBS Snapshot', 'AWS EBS Volume', 'AWS EBS Volume Encryption Account Setting', 'AWS ECS Cluster', 'AWS ECS Container', 'AWS ECS Service', 'AWS ECS Task', 'AWS ECS Task Definition', 'AWS ECS Node', 'AWS EC2 Elastic IP', 'AWS EC2 Instance', 'AWS EC2 Key Pair', 'AWS EC2 Network Interface', 'AWS EC2 Security Group', 'AWS Egress Only Internet Gateways', 'AWS Elasticsearch Domain', 'AWS Elastic BeanStalk Configuration Setting', 'AWS Elastic BeanStalk Environment', 'AWS Elastic Cache Cluster', 'AWS Elastic File System', 'AWS Elastic Load Balancer', 'AWS Elastic Load Balancer Listener', 'AWS Elastic Loadbalancer Listener Rule', 'AWS ELBv2 Target Group', 'AWS ELBv2 Target Group Health', 'AWS EMR Cluster', 'AWS EMR Cluster Security Configuration', 'AWS FSx File System', 'AWS Fargate Profile', 'AWS Glue Database', 'AWS Glue Security Configuration', 'AWS IAM Account Summary', 'AWS IAM Group', 'AWS IAM Inline Policy', 'AWS IAM Password Policy', 'AWS IAM Permission Boundary', 'AWS IAM Policy', 'AWS IAM Role', 'AWS IAM Server Certificate', 'AWS IAM User', 'AWS IAM User Access Key', 'AWS IAM User SSH Key', 'AWS IAM Virtual MFA Device', 'AWS Identity Center Group', 'AWS Identity Center Instance', 'AWS Identity Center User', 'AWS Kafka Cluster', 'AWS Kinesis Firehose Stream', 'AWS Kinesis Stream', 'AWS Kubernetes Cluster EKS', 'AWS KMS Key', 'AWS KMS Key Policy', 'AWS Lambda Function', 'AWS Lambda Layer', 'AWS Lightsail Bucket', 'AWS Lightsail Database', 'AWS Lightsail Instance', 'AWS Lightsail Instance Alarm', 'AWS Lightsail Load Balancers', 'AWS Machine Image', 'AWS MemoryDB Cluster', 'AWS MQ Broker', 'AWS MWAA Environment', 'AWS Neptune DB Cluster', 'AWS Neptune DB Cluster Parameter Group', 'AWS OpenSearch Domain', 'AWS Organization', 'AWS Organizational Unit', 'AWS Permission Set', 'AWS RDS Cluster', 'AWS RDS Cluster Parameter', 'AWS RDS Cluster Snapshot', 'AWS RDS Instance', 'AWS RDS Parameter', 'AWS RDS Snapshot', 'AWS Redshift Cluster', 'AWS Redshift Cluster Parameter', 'AWS Redshift Reserved Node', 'AWS Root Organizational Unit', 'AWS Route53 Domain', 'AWS Route53 Record Value', 'AWS S3 Bucket', 'AWS SageMaker Compilation Jobs', 'AWS SageMaker Endpoint', 'AWS SageMaker Endpoint Config', 'AWS SageMaker Hyper Parameter Tuning Job', 'AWS SageMaker Inference Recommender', 'AWS SageMaker Instance', 'AWS SageMaker Labeling Job', 'AWS SageMaker Model', 'AWS SageMaker Model Package', 'AWS SageMaker Processing Jobs', 'AWS SageMaker Shadow Test', 'AWS SageMaker Training Job', 'AWS SageMaker Transformation Jobs', 'AWS Secrets Manager', 'AWS SNS Topic', 'AWS SQS Queue', 'AWS Shield Emergency Contact', 'AWS Shield Protection', 'AWS Shield Subscription', 'AWS SSM Association', 'AWS SSM Instance Information', 'AWS SSM Parameter', 'AWS Transfer Server', 'AWS Trusted Advisor', 'AWS Virtual Private Cloud', 'AWS VPC Accepter Peering Connection', 'AWS VPC Endpoint', 'AWS VPC Flow Log', 'AWS VPC Internet Gateway', 'AWS VPC NAT Gateway', 'AWS VPC Network ACL', 'AWS VPC Peering Connection', 'AWS VPC Requester Peering Connection', 'AWS VPC Route Table', 'AWS VPC Subnet', 'AWS VPC Transit Gateway', 'AWS VPN Connection', 'AWS VPN Gateway', 'AWS WAF ACL', 'AWS WAF Regional', 'AWS WorkSpaces Directory', 'AWS WorkSpaces Group', 'AWS WorkSpaces Space', 'AWS XRay Encryption Config', 'Azure Activity Log Alert', 'Azure Advisor', 'Azure AI Content Filter Policy', 'Azure AI Custom Vision Service', 'Azure AI Deployment', 'Azure AI Face API Service', 'Azure AI Service', 'Azure AI Service Multi Account', 'Azure AI Speech Service', 'Azure AI Translator Service', 'Azure All Activity Log Alert', 'Azure All Defender For Cloud Pricing Configurations', 'Azure All Defender For Cloud Settings', 'Azure Api Management Named Value', 'Azure Api Management Service', 'Azure Api Management Service Backend', 'Azure Api Management Service Portal Setting', 'Azure App Configuration Store', 'Azure Application Gateway', 'Azure Application Gateway Web Application Firewall Policy', 'Azure App Registration', 'Azure App Service Certificate', 'Azure App Service Plan', 'Azure App Service Web App', 'Azure App Service Web App Auth Settings', 'Azure App Service Web App Configuration', 'Azure App Service Web App Slot', 'Azure Authorization Policy', 'Azure Automation Account', 'Azure Automation Account Variable', 'Azure Backend Address Pool', 'Azure Blob Container', 'Azure Blob Service', 'Azure Bot Service', 'Azure CDN Endpoint', 'Azure CDN Profile', 'Azure Classic Front Door', 'Azure Computer Vision Service', 'Azure Container Instance', 'Azure Container App', 'Azure Container Registry', 'Azure Container Repository', 'Azure Content Safety Service', 'Azure Cosmos DB Account', 'Azure Cosmos DB Account Advanced Threat Protection', 'Azure Cost Management and Billing', 'Azure Data Factory', 'Azure Data Factory Integration Runtime', 'Azure Data Factory Linked Service', 'Azure Defender For Cloud Auto Provisioning Setting', 'Azure Defender For Cloud Pricing Configurations', 'Azure Defender For Cloud Settings', 'Azure Diagnostic Setting', 'Azure Directory Role Definition', 'Azure Directory Role Assignment', 'Azure Disk', 'Azure DNS Record Set', 'Azure DNS Record Value', 'Azure DNS Zone', 'Azure Document Intelligence', 'Azure Frontend IP Configuration', 'Azure Front Door Web Application Firewall Policy', 'Azure Health Insights', 'Azure Health Probe', 'Azure IAM Custom Role', 'Azure IAM Role', 'Azure Identity', 'Azure Immersive Reader Service', 'Azure Inbound NAT Rule', 'Azure Key Vault', 'Azure Key Vault Certificate', 'Azure Key Vault Key', 'Azure Key Vault Secret', 'Azure Kubernetes Cluster AKS', 'Azure Kubernetes Cluster Upgrade Profile', 'Azure Language Service', 'Azure Load Balancer', 'Azure Load Balancing Rule', 'Azure Log Profile', 'Azure Machine Learning Workspace', 'Azure Management Group', 'Azure MariaDB Server Security Policy', 'Azure Maria DB Server', 'Azure MySQL Database', 'Azure MySQL Flexible Server', 'Azure MySQL Flexible Server Firewall Rule', 'Azure MySQL Server', 'Azure MySQL Server Firewall Rule', 'Azure MySQL Server Security Alert Policy', 'Azure NAT Gateway', 'Azure Network Interface', 'Azure Network Security Group', 'Azure Network Watcher', 'Azure Network Watcher Flow Log', 'Azure OpenAI Account', 'Azure Outbound Rule', 'Azure Postgres Database', 'Azure Postgres Flexible Server', 'Azure Postgres Flexible Server All Parameters', 'Azure Postgres Flexible Server Firewall Rule', 'Azure Postgres Flexible Server Parameter', 'Azure Postgres Server', 'Azure Postgres Server All Parameters', 'Azure Postgres Server Firewall Rule', 'Azure Postgres Server Parameter', 'Azure Postgres Server Security Alert Policy', 'Azure Private Endpoint', 'Azure Private Endpoint Connection', 'Azure Private Link', 'Azure Public IP Address', 'Azure Queue', 'Azure Redis Cache', 'Azure Resource Group', 'Azure Role Assignment', 'Azure Route Table', 'Azure Scale Set Virtual Machine', 'Azure Scale Set Virtual Machine Extension', 'Azure Security Contact', 'Azure Security Rule', 'Azure Service Principal', 'Azure SQL Advanced Threat Protection Setting', 'Azure SQL Blob Auditing Policy', 'Azure SQL Database', 'Azure SQL Database Blob Auditing Policy', 'Azure SQL Database Security Alert Policy', 'Azure SQL Managed Instance', 'Azure SQL Managed Instance Security Alert', 'Azure SQL Managed Instance vulnerability assessment', 'Azure SQL Server', 'Azure SQL Server Blob Auditing Policy', 'Azure SQL Server ENCRYPTION Protector', 'Azure SQL Server Firewall Rule', 'Azure SQL Server Vulnerability assessment', 'Azure SQL Vulnerability assessment setting', 'Azure Static Web App', 'Azure Storage Account', 'Azure Storage Account Blob All Diagnostic Setting', 'Azure Storage Account Queue All Diagnostic Setting', 'Azure Storage Account Table', 'Azure Storage Account Table All Diagnostic Setting', 'Azure Subnet', 'Azure Subscription', 'Azure Subscription Geolocations', 'Azure Synapse Sql Pool', 'Azure Synapse Sql Pool Vulnerability Assessment', 'Azure Synapse Workspace', 'Azure Synapse Workspace Sql Server Tls Setting', 'Azure Tenant', 'Azure Traffic Manager', 'Azure User', 'Azure User Group', 'Azure User Registration Details', 'Azure Virtual Machine', 'Azure Virtual Machine Extension', 'Azure Virtual Machine Scale Set', 'Azure Virtual Network', 'Azure Virtual Network Gateway', 'Camera', 'Cameras and Vision Platforms', 'Car Multimedia', 'Clocks and NTP Servers', 'Cloud Endpoint', 'Cloud NAT', 'Cloud Router', 'Conferencing Solution', 'Container Image', 'Container Image Tag', 'Container Registry', 'Container Repository', 'Copier', 'Developer Repository', 'DigitalOcean App', 'DigitalOcean CDN Endpoint', 'DigitalOcean Container Registry', 'DigitalOcean Container Repository', 'DigitalOcean Database', 'DigitalOcean Database Cluster', 'DigitalOcean Database User', 'DigitalOcean Domain', 'DigitalOcean Domain Record', 'DigitalOcean Domain Record Value', 'DigitalOcean Droplet', 'DigitalOcean Droplet Backup', 'DigitalOcean Droplet Snapshot', 'DigitalOcean Firewall', 'DigitalOcean Kubernetes Cluster', 'DigitalOcean Kubernetes Node', 'DigitalOcean Kubernetes Node Pool', 'DigitalOcean Load Balancer', 'DigitalOcean Reserved IP', 'DigitalOcean SSH Key', 'DigitalOcean Volume', 'DigitalOcean Volume Snapshot', 'DigitalOcean VPC', 'Dynamic Admission Controller', 'Doorbell', 'DVR', 'eBook', 'Embedded', 'Enterprise IoT', 'Entra ID Group', 'Entra ID User', 'Extender', 'External DNS Hosted Zone', 'External DNS Name', 'External DNS Value', 'Fire Detection and Access Control', 'Gaming Console', 'Gateway', 'GCP API Key', 'GCP Artifact Registry', 'GCP Artifact Repository', 'GCP BigQuery Dataset', 'GCP Bigtable Instance', 'GCP Bigtable Instance Cluster', 'GCP Cloud Armor Security Policy', 'GCP Cloud Deploy Delivery Pipeline', 'GCP Cloud Deploy Target', 'GCP Cloud Function', 'GCP Cloud Run Job', 'GCP Cloud Run Revision', 'GCP Cloud Run Service', 'GCP Cloud Storage', 'GCP Composer Environment', 'GCP Compute Auto Scaler', 'GCP Compute Disk', 'GCP Compute Image', 'GCP Compute Instance', 'GCP Compute Instance Group', 'GCP Compute Instance Group Manager', 'GCP Compute Instance Template', 'GCP Compute Snapshot', 'GCP Container Registry', 'GCP Container Repository', 'GCP Data Fusion Instance', 'GCP Dataflow Job', 'GCP Dataplex Lake', 'GCP Dataplex Lake Zone', 'GCP Dataproc Cluster', 'GCP Deployment Manager Deployment', 'GCP Deployment Manifest', 'GCP DNS Policy', 'GCP DNS Record Set', 'GCP DNS Record Value', 'GCP DNS Zone', 'GCP Filestore Backup', 'GCP Filestore Instance', 'GCP Filestore Instance Snapshot', 'GCP Firestore Database', 'GCP Folder', 'GCP IAM Group', 'GCP IAM Member', 'GCP IAM Role', 'GCP IAM Role Assignment', 'GCP IAM Service Account', 'GCP IAM Service Account Key', 'GCP KMS Crypto Key', 'GCP KMS Key Ring', 'GCP Kubernetes Cluster GKE', 'GCP Kubernetes Engine Node Pool', 'GCP Load Balancer Backend Bucket', 'GCP Load Balancer Backend Service', 'GCP Load Balancer Forwarding Rule', 'GCP Load Balancer SSL Policy', 'GCP Load Balancer Target HTTPS Proxy', 'GCP Load Balancer Target HTTP Proxy', 'GCP Load Balancer URL Map', 'GCP Logging Sink', 'GCP MemoryStore Memcached Instance', 'GCP MemoryStore Redis Instance', 'GCP Organization', 'GCP Project', 'GCP Pub Sub Subscription', 'GCP Pub Sub Topic', 'GCP Secret Manager Secret', 'GCP Spanner Database', 'GCP Spanner Instance', 'GCP Spanner Instance Backup', 'GCP Spanner Instance Config', 'GCP SQL Instance', 'GCP SQL User', 'GCP Vertex AI Batch Prediction', 'GCP Vertex AI Custom Jobs', 'GCP Vertex AI Dataset', 'GCP Vertex AI Deployment Resource Pool', 'GCP Vertex AI Endpoint', 'GCP Vertex AI Hyper Parameter Tuning Jobs', 'GCP Vertex AI Metadata', 'GCP Vertex AI Models Registry', 'GCP Vertex AI Notebook Instance', 'GCP Vertex AI Persistent Resources', 'GCP Vertex AI Tensorboard Instance', 'GCP Vertex AI Training Pipeline', 'GCP Vertex AI Vector Search Indexes', 'GCP Vertex AI Vector Search Index Endpoint', 'GCP VPC Firewall', 'GCP VPC Firewall Network Tag', 'GCP VPC Network', 'GCP VPC Sub Network', 'Google Cloud Billing', 'Google Cloud Cost Management', 'Google Cloud Recommender', 'Google My Drive', 'Google Shared Drive', 'Health Monitor', 'Home Assistant', 'Home Hub', 'Hub', 'ID Card Printer', 'IP Phone', 'Kubernetes Cluster Role', 'Kubernetes Cluster Role Binding', 'Kubernetes Config Map', 'Kubernetes CronJob', 'Kubernetes Daemon Set', 'Kubernetes Deployment', 'Kubernetes Group', 'Kubernetes Job', 'Kubernetes Namespace', 'Kubernetes Network Policy', 'Kubernetes Persistent Volume', 'Kubernetes Replica Set', 'Kubernetes Role', 'Kubernetes Role Binding', 'Kubernetes Secret', 'Kubernetes Service', 'Kubernetes Service Account', 'Kubernetes Stateful Set', 'Kubernetes User', 'Kubernetes Volume', 'Kubernetes Node', 'K8s Cluster Node', 'K8s Pod', 'Lighting Solution', 'Light Bulb', 'Light Controller', 'Linux desktop', 'Linux laptop', 'Linux Server', 'Linux workstation', 'macOS desktop', 'macOS laptop', 'macOS Server', 'macOS workstation', 'Mesh', 'Microsoft 365 OneDrive', 'Mobile', 'NAS', 'Network Device', 'Network Storage', 'Okta User', 'Okta Group', 'Oracle Compartment', 'Oracle Tenant', 'Oracle Artifact', 'Oracle Artifact Repository', 'Oracle Authentication Policy', 'Oracle Block Volume', 'Oracle Block Volume Backup', 'Oracle Boot Volume', 'Oracle Boot Volume Backup', 'Oracle Bucket', 'Oracle Cloud Guard Config', 'Oracle Compute Instance', 'Oracle Container Registry', 'Oracle Container Repository', 'Oracle Customer Secret Key', 'Oracle Database', 'Oracle Database Home', 'Oracle DNS Zone', 'Oracle Event Rule', 'Oracle File System', 'Oracle File System Export', 'Oracle File System Export Options', 'Oracle Group', 'Oracle IAM Role', 'Oracle Instance Pool', 'Oracle Kubernetes Cluster', 'Oracle Kubernetes Node Pool', 'Oracle Load Balancer', 'Oracle Log', 'Oracle Log Group', 'Oracle Network Load Balancer', 'Oracle Network Security Group', 'Oracle Policy', 'Oracle Reserved IP', 'Oracle Security List', 'Oracle Subnet', 'Oracle User', 'Oracle User API Key', 'Oracle User Auth Token', 'Oracle VCN', 'Oracle VNIC', 'Oracle VNIC Attachment', 'Oracle Volume Backup Policy', 'Oracle Zone Record', 'Oracle Zone Record Value', 'Organization Repository', 'Ping ID User', 'Ping ID Group', 'Phone Adapter', 'Physical Server', 'POS solutions', 'Printer', 'Radio', 'Receiver', 'Repository', 'Router', 'Safety, Security and Communication System', 'Security', 'Self Managed Kubernetes Cluster', 'Server Infrastructure', 'Set Top Boxes', 'Smart Home', 'Smart Office', 'Smart Plug', 'Smart TV', 'Smart Watch', 'Snowflake Database', 'Solar Energy Solution', 'Speaker', 'Static Admission Controller', 'Storage', 'Streamer', 'Subnet', 'Surveillance System', 'Switch', 'Tablet', 'Touchscreens and control System', 'TV Tuner', 'Unknown Device', 'Unknown Server', 'Unknown workstation', 'UPS', 'User', 'Vacuum', 'Video', 'Virtual Desktop Interface', 'Virtual Network Peering', 'Virtual Server', 'Water Control', 'Windows desktop', 'Windows laptop', 'Windows Server', 'Windows workstation')]
        [string[]]$ResourceType,

        [Parameter(Mandatory = $false)]
        [Alias('assetEnvironment__nin')]
        [string[]]$AssetEnvironmentNin,

        [Parameter(Mandatory = $false)]
        [Alias('k8sVersion__nin')]
        [string[]]$K8sVersionNin,

        [Parameter(Mandatory = $false)]
        [Alias('names__nin')]
        [string[]]$NamesNin,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentUuid,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudTagsKey,

        [Parameter(Mandatory = $false)]
        [int64[]]$CoreCount,

        [Parameter(Mandatory = $false)]
        [Alias('osVersion__nin')]
        [string[]]$OsVersionNin,

        [Parameter(Mandatory = $false)]
        [bool[]]$ServiceAccount,

        [Parameter(Mandatory = $false)]
        [Alias('subCategory__nin')]
        [ValidateSet('All', 'Access Key and Secret', 'Access Management', 'Account', 'Account Group', 'AD Objects', 'Administrative Unit', 'Admission Controller', 'AI Service', 'AI Infrastructure', 'Analytics', 'API Gateway', 'Audio Visual', 'Audit Log', 'Backup', 'Block', 'Block Storage', 'Bucket', 'Cache', 'Certificate', 'CI CD', 'Cost Management and Optimization', 'Cluster', 'Code Repository', 'Configuration Policy', 'Container', 'Container Host', 'Container Management', 'Content Delivery Network', 'Database', 'Data Pipeline', 'Desktop', 'Developer Tool', 'Domain Name Service', 'ECS Workload', 'Embedded', 'Energy', 'Fargate', 'File', 'File Storage', 'Firewall', 'Function', 'Gaming', 'Gateway', 'Infrastructure as Code', 'IAM Policy', 'IP Phone', 'Image', 'Key-Value Store', 'Kubernetes Network', 'Kubernetes Secret', 'Kubernetes Storage', 'Kubernetes Workload', 'Laptop', 'Load Balancer', 'Machine Learning', 'Medical Device', 'Mobile', 'Monitoring and Logging', 'Namespace', 'Network Access Control', 'Network Device', 'Network Interface', 'Network Security Group', 'Network', 'Non-Relational Database - NoSQL', 'Notification Service', 'Object', 'Object Storage', 'Other Device', 'Other Server', 'Other Workstation', 'Payment System', 'Peering', 'Physical Server', 'Printer', 'Queuing Service', 'Relational Database - SQL', 'Repository', 'Resource Management', 'Role', 'Roles & Permissions', 'SaaS', 'Secret', 'Security', 'Security Management', 'Serverless Function', 'Server Infrastructure', 'Service Account', 'Smart Office', 'Smart Watch', 'Storage', 'UMPC', 'Users and Groups', 'Video', 'Virtual Disk', 'Virtual Machine', 'Virtual Network')]
        [string[]]$SubCategoryNin,

        [Parameter(Mandatory = $false)]
        [string[]]$DiscoveryMethods,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sVersion,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Infected', 'Healthy')]
        [string[]]$InfectionStatus,

        [Parameter(Mandatory = $false)]
        [string[]]$TcpPorts,

        [Parameter(Mandatory = $false)]
        [Alias('givenName__contains')]
        [string[]]$GivenNameContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR')]
        [string[]]$ActiveCoverage,

        [Parameter(Mandatory = $false)]
        [string[]]$CountsFor,

        [Parameter(Mandatory = $false)]
        [Alias('coreCount__nin')]
        [int64[]]$CoreCountNin,

        [Parameter(Mandatory = $false)]
        [Alias('rangerTagKey__contains')]
        [string[]]$RangerTagKeyContains,

        [Parameter(Mandatory = $false)]
        [string[]]$ThreatDetectionStatus,

        [Parameter(Mandatory = $false)]
        [Alias('rangerTagsKeyValue__nin')]
        [string[]]$RangerTagsKeyValueNin,

        [Parameter(Mandatory = $false)]
        [Alias('architecture__nin')]
        [string[]]$ArchitectureNin,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sNamespace,

        [Parameter(Mandatory = $false)]
        [Alias('identityAdMachineDistinguishedName__contains')]
        [string[]]$IdentityAdMachineDistinguishedNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentS1AgentLiveUpdatesVersion__contains')]
        [string[]]$AgentS1AgentLiveUpdatesVersionContains,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sType,

        [Parameter(Mandatory = $false)]
        [string[]]$OnPremisesSamAccountName,

        [Parameter(Mandatory = $false)]
        [Alias('userPrincipalName__contains')]
        [string[]]$UserPrincipalNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$UniqueName,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudProviderAccountId,

        [Parameter(Mandatory = $false)]
        [Alias('agentNetworkStatus__nin')]
        [string[]]$AgentNetworkStatusNin,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsRogues,

        [Parameter(Mandatory = $false)]
        [ValidateSet('All', 'Access Key and Secret', 'Access Management', 'Account', 'Account Group', 'AD Objects', 'Administrative Unit', 'Admission Controller', 'AI Service', 'AI Infrastructure', 'Analytics', 'API Gateway', 'Audio Visual', 'Audit Log', 'Backup', 'Block', 'Block Storage', 'Bucket', 'Cache', 'Certificate', 'CI CD', 'Cost Management and Optimization', 'Cluster', 'Code Repository', 'Configuration Policy', 'Container', 'Container Host', 'Container Management', 'Content Delivery Network', 'Database', 'Data Pipeline', 'Desktop', 'Developer Tool', 'Domain Name Service', 'ECS Workload', 'Embedded', 'Energy', 'Fargate', 'File', 'File Storage', 'Firewall', 'Function', 'Gaming', 'Gateway', 'Infrastructure as Code', 'IAM Policy', 'IP Phone', 'Image', 'Key-Value Store', 'Kubernetes Network', 'Kubernetes Secret', 'Kubernetes Storage', 'Kubernetes Workload', 'Laptop', 'Load Balancer', 'Machine Learning', 'Medical Device', 'Mobile', 'Monitoring and Logging', 'Namespace', 'Network Access Control', 'Network Device', 'Network Interface', 'Network Security Group', 'Network', 'Non-Relational Database - NoSQL', 'Notification Service', 'Object', 'Object Storage', 'Other Device', 'Other Server', 'Other Workstation', 'Payment System', 'Peering', 'Physical Server', 'Printer', 'Queuing Service', 'Relational Database - SQL', 'Repository', 'Resource Management', 'Role', 'Roles & Permissions', 'SaaS', 'Secret', 'Security', 'Security Management', 'Serverless Function', 'Server Infrastructure', 'Service Account', 'Smart Office', 'Smart Watch', 'Storage', 'UMPC', 'Users and Groups', 'Video', 'Virtual Disk', 'Virtual Machine', 'Virtual Network')]
        [string[]]$SubCategory,

        [Parameter(Mandatory = $false)]
        [string[]]$OsNameVersion,

        [Parameter(Mandatory = $false)]
        [string[]]$OnPremisesImmutableId,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentRangerStatus,

        [Parameter(Mandatory = $false)]
        [Alias('osVersion__contains')]
        [string[]]$OsVersionContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not Reviewed', 'Under Analysis', 'Not Trusted', 'Allowed', '')]
        [string[]]$DeviceReview,

        [Parameter(Mandatory = $false)]
        [string[]]$AllTagsKey,

        [Parameter(Mandatory = $false)]
        [Alias('serialNumber__contains')]
        [string[]]$SerialNumberContains,

        [Parameter(Mandatory = $false)]
        [Alias('hostnames__contains')]
        [string[]]$HostnamesContains,

        [Parameter(Mandatory = $false)]
        [string[]]$Department,

        [Parameter(Mandatory = $false)]
        [Alias('identityAdMachineMembership__contains')]
        [string[]]$IdentityAdMachineMembershipContains,

        [Parameter(Mandatory = $false)]
        [Alias('otherMails__contains')]
        [string[]]$OtherMailsContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sType__nin')]
        [string[]]$K8sTypeNin,

        [Parameter(Mandatory = $false)]
        [Alias('distinguishedName__contains')]
        [string[]]$DistinguishedNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$ObjectClass,

        [Parameter(Mandatory = $false)]
        [Alias('forest__contains')]
        [string[]]$ForestContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sAnnotationsUnifiedKeyValue__contains')]
        [string[]]$K8sAnnotationsUnifiedKeyValueContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OtherMails,

        [Parameter(Mandatory = $false)]
        [string[]]$Visibility,

        [Parameter(Mandatory = $false)]
        [Alias('scanStatus__contains')]
        [string[]]$ScanStatusContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentVssRollbackStatus__nin')]
        [string[]]$AgentVssRollbackStatusNin,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentConsoleMigrationStatus,

        [Parameter(Mandatory = $false)]
        [string[]]$Architecture,

        [Parameter(Mandatory = $false)]
        [Alias('badPasswordTime__between')]
        [string]$BadPasswordTimeBetween,

        [Parameter(Mandatory = $false)]
        [Alias('identityAdUserMembership__contains')]
        [string[]]$IdentityAdUserMembershipContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentDvConnectivity__nin')]
        [string[]]$AgentDvConnectivityNin,

        [Parameter(Mandatory = $false)]
        [Alias('displayName__contains')]
        [string[]]$DisplayNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('last_modified_time__between')]
        [string]$LastModifiedTimeBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$EmployeeType,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentVssProtectionStatus,

        [Parameter(Mandatory = $false)]
        [Alias('id__contains')]
        [string[]]$IdContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderAccountName__contains')]
        [string[]]$CloudProviderAccountNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('internalIps__contains')]
        [string[]]$InternalIpsContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Active', 'Inactive')]
        [string[]]$AssetStatus,

        [Parameter(Mandatory = $false)]
        [Alias('eppUnsupportedUnknown__nin')]
        [string[]]$EppUnsupportedUnknownNin,

        [Parameter(Mandatory = $false)]
        [string[]]$Surname,

        [Parameter(Mandatory = $false)]
        [bool[]]$AgentConfigurableNetworkQuarantine,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentHealthStatus,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentRangerVersion,

        [Parameter(Mandatory = $false)]
        [Alias('domain__nin')]
        [string[]]$DomainNin,

        [Parameter(Mandatory = $false)]
        [Alias('agentDiskMetricsVolumeType__nin')]
        [string[]]$AgentDiskMetricsVolumeTypeNin,

        [Parameter(Mandatory = $false)]
        [Alias('agentLastLoggedInUser__contains')]
        [string[]]$AgentLastLoggedInUserContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sClusterId__contains')]
        [string[]]$K8sClusterIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudTagsKey__contains')]
        [string[]]$CloudTagsKeyContains,

        [Parameter(Mandatory = $false)]
        [Alias('tagsKeyValue__nin')]
        [string[]]$TagsKeyValueNin,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentAgentVersion,

        [Parameter(Mandatory = $false)]
        [Alias('allTagsKey__exists')]
        [string[]]$AllTagsKeyExists,

        [Parameter(Mandatory = $false)]
        [Alias('objectCategory__nin')]
        [string[]]$ObjectCategoryNin,

        [Parameter(Mandatory = $false)]
        [Alias('userAccountControl__nin')]
        [int64[]]$UserAccountControlNin,

        [Parameter(Mandatory = $false)]
        [Alias('agentDiskMetricsFreePercentage__gte')]
        [double]$AgentDiskMetricsFreePercentageGte,

        [Parameter(Mandatory = $false)]
        [Alias('agentAgentVersion__contains')]
        [string[]]$AgentAgentVersionContains,

        [Parameter(Mandatory = $false)]
        [string[]]$Domain,

        [Parameter(Mandatory = $false)]
        [Alias('userPasswordExpiryTimeComputed__between')]
        [string]$UserPasswordExpiryTimeComputedBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$ScanStatus,

        [Parameter(Mandatory = $false)]
        [Alias('agentVssVolumesDiffAreaFreePercentage__between')]
        [string]$AgentVssVolumesDiffAreaFreePercentageBetween,

        [Parameter(Mandatory = $false)]
        [bool[]]$AgentDiskEncryption,

        [Parameter(Mandatory = $false)]
        [bool[]]$Enabled,

        [Parameter(Mandatory = $false)]
        [Alias('userPrincipalName__nin')]
        [string[]]$UserPrincipalNameNin,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderProjectId__contains')]
        [string[]]$CloudProviderProjectIdContains,

        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/xdr/assets/actions/perform-unified-action"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data' -NameMap @{ 'TagsKeyContains' = 'tagsKey__contains'; 'AgentOperationalStateNin' = 'agentOperationalState__nin'; 'AssetCriticalityNin' = 'assetCriticality__nin'; 'InfectionStatusNin' = 'infectionStatus__nin'; 'StateNin' = 'state__nin'; 'CloudProviderAccountNameNin' = 'cloudProviderAccountName__nin'; 'AgentConsoleMigrationStatusNin' = 'agentConsoleMigrationStatus__nin'; 'K8sRunningOnNodesContains' = 'k8sRunningOnNodes__contains'; 'CloudResourceIdContains' = 'cloudResourceId__contains'; 'CloudProviderSubscriptionIdContains' = 'cloudProviderSubscriptionId__contains'; 'TagsKeyNin' = 'tagsKey__nin'; 'AgentDiskMetricsFreePercentageBetween' = 'agentDiskMetricsFreePercentage__between'; 'TagsKeyExists' = 'tagsKey__exists'; 'ScanStatusNin' = 'scanStatus__nin'; 'CpuContains' = 'cpu__contains'; 'EncryptionTypeNin' = 'encryptionType__nin'; 'IpAddressContains' = 'ipAddress__contains'; 'TagsKeyValueContains' = 'tagsKeyValue__contains'; 'CloudTagsKeyNin' = 'cloudTagsKey__nin'; 'AgentVssProtectionStatusNin' = 'agentVssProtectionStatus__nin'; 'RiskFactorsNin' = 'riskFactors__nin'; 'TagsKeyNexists' = 'tagsKey__nexists'; 'IdentityAdMachineContains' = 'identityAdMachine__contains'; 'CloudProviderAccountIdContains' = 'cloudProviderAccountId__contains'; 'ImageNameContains' = 'imageName__contains'; 'AgentLocationNin' = 'agentLocation__nin'; 'AgentDvConnectivityLastUpdatedDtBetween' = 'agentDvConnectivityLastUpdatedDt__between'; 'SubnetsContains' = 'subnets__contains'; 'NetworkNameNin' = 'networkName__nin'; 'ThreatDetectionStatusNin' = 'threatDetectionStatus__nin'; 'OnPremisesSamAccountNameContains' = 'onPremisesSamAccountName__contains'; 'ActiveCoverageNin' = 'activeCoverage__nin'; 'AllTagsKeyValueNin' = 'allTagsKeyValue__nin'; 'RegionNin' = 'region__nin'; 'AgentConfigurableNetworkQuarantineNin' = 'agentConfigurableNetworkQuarantine__nin'; 'AllTagsKeyNin' = 'allTagsKey__nin'; 'GatewayIpsContains' = 'gatewayIps__contains'; 'ManufacturerNin' = 'manufacturer__nin'; 'OnPremisesLastSyncTimeBetween' = 'onPremisesLastSyncTime__between'; 'CloudTagsKeyValueNin' = 'cloudTagsKeyValue__nin'; 'ObjectCountNin' = 'objectCount__nin'; 'K8sResourceIdContains' = 'k8sResourceId__contains'; 'OsNameVersionNin' = 'osNameVersion__nin'; 'MissingCoverageNin' = 'missingCoverage__nin'; 'AssetStatusNin' = 'assetStatus__nin'; 'LastActiveDtBetween' = 'lastActiveDt__between'; 'StateContains' = 'state__contains'; 'IdentityAdContains' = 'identityAd__contains'; 'OnPremisesUserPrincipalNameContains' = 'onPremisesUserPrincipalName__contains'; 'LegacyIdentityPolicyNameContains' = 'legacy_identity_policy_name__contains'; 'RegionContains' = 'region__contains'; 'AgentHealthStatusNin' = 'agentHealthStatus__nin'; 'AgentRangerVersionNin' = 'agentRangerVersion__nin'; 'DeviceReviewNin' = 'deviceReview__nin'; 'RangerTagKeyValueContains' = 'rangerTagKeyValue__contains'; 'AssetContactEmailNin' = 'assetContactEmail__nin'; 'AgentDiskMetricsFreePercentageLte' = 'agentDiskMetricsFreePercentage__lte'; 'K8sNodeContains' = 'k8sNode__contains'; 'MailContains' = 'mail__contains'; 'K8sNodeNin' = 'k8sNode__nin'; 'SerialNumberNin' = 'serialNumber__nin'; 'AgentSubscribeOnDtBetween' = 'agentSubscribeOnDt__between'; 'OnPremisesDistinguishedNameContains' = 'onPremisesDistinguishedName__contains'; 'ExpirationTimeBetween' = 'expirationTime__between'; 'DomainContains' = 'domain__contains'; 'OsNameVersionContains' = 'osNameVersion__contains'; 'ResourceTypeNin' = 'resourceType__nin'; 'GatewayMacsContains' = 'gatewayMacs__contains'; 'AgentCustomerIdentifierContains' = 'agentCustomerIdentifier__contains'; 'OsNin' = 'os__nin'; 'K8sClusterNin' = 'k8sCluster__nin'; 'CnContains' = 'cn__contains'; 'K8sNamespaceContains' = 'k8sNamespace__contains'; 'CnNin' = 'cn__nin'; 'ManufacturerContains' = 'manufacturer__contains'; 'OnPremisesDomainNameContains' = 'onPremisesDomainName__contains'; 'LastLogonTimeBetween' = 'lastLogonTime__between'; 'ObjectClassNin' = 'objectClass__nin'; 'AgentFullDiskScanDtBetween' = 'agentFullDiskScanDt__between'; 'K8sLabelsUnifiedKeyContains' = 'k8sLabelsUnifiedKey__contains'; 'AgentAntiTamperingStatusNin' = 'agentAntiTamperingStatus__nin'; 'IdentityAdUserContains' = 'identityAdUser__contains'; 'EntraidGroupTypeNin' = 'entraidGroupType__nin'; 'ForestNin' = 'forest__nin'; 'SurfacesNin' = 'surfaces__nin'; 'RangerTagsKeyNin' = 'rangerTagsKey__nin'; 'OnPremisesSecurityIdentifierContains' = 'onPremisesSecurityIdentifier__contains'; 'AgentPendingActionsNin' = 'agentPendingActions__nin'; 'IdIn' = 'id__in'; 'CloudTagsKeyValueContains' = 'cloudTagsKeyValue__contains'; 'ResourceTypeContains' = 'resourceType__contains'; 'MemoryReadableNin' = 'memoryReadable__nin'; 'K8sLabelsUnifiedKeyValueContains' = 'k8sLabelsUnifiedKeyValue__contains'; 'AgentUuidContains' = 'agentUuid__contains'; 'K8sClusterContains' = 'k8sCluster__contains'; 'CloudProviderOrganizationUnitContains' = 'cloudProviderOrganizationUnit__contains'; 'CloudProviderOrganizationContains' = 'cloudProviderOrganization__contains'; 'AgentLocationAwarenessContains' = 'agentLocationAwareness__contains'; 'SamAccountNameNin' = 'samAccountName__nin'; 'IdentityAdUserDistinguishedNameContains' = 'identityAdUserDistinguishedName__contains'; 'ObjectSidContains' = 'objectSid__contains'; 'GroupTypeNin' = 'groupType__nin'; 'OsFamilyNin' = 'osFamily__nin'; 'MacAddressesContains' = 'macAddresses__contains'; 'ProxyAddressesContains' = 'proxyAddresses__contains'; 'AgentRangerStatusNin' = 'agentRangerStatus__nin'; 'ObjectGuidContains' = 'objectGuid__contains'; 'DetectedFromSiteNin' = 'detectedFromSite__nin'; 'NameContains' = 'name__contains'; 'K8sAnnotationsUnifiedKeyContains' = 'k8sAnnotationsUnifiedKey__contains'; 'ThreatDetectionStatusContains' = 'threatDetectionStatus__contains'; 'FirstSeenDtBetween' = 'firstSeenDt__between'; 'LastUpdateDtBetween' = 'lastUpdateDt__between'; 'LockOutTimeBetween' = 'lockOutTime__between'; 'DiscoveryMethodsNin' = 'discoveryMethods__nin'; 'CloudProviderAccountIdNin' = 'cloudProviderAccountId__nin'; 'AgentVssServiceStatusNin' = 'agentVssServiceStatus__nin'; 'AgentVssLastSnapshotDtBetween' = 'agentVssLastSnapshotDt__between'; 'AgentAgentVersionNin' = 'agentAgentVersion__nin'; 'AllTagsKeyNexists' = 'allTagsKey__nexists'; 'AgentMissingPermissionsNin' = 'agentMissingPermissions__nin'; 'ServicePrincipalNameContains' = 'servicePrincipalName__contains'; 'DeletedTimeBetween' = 'deletedTime__between'; 'S1UpdatedAtBetween' = 's1UpdatedAt__between'; 'AgentInstallerTypeNin' = 'agentInstallerType__nin'; 'AssetEnvironmentNin' = 'assetEnvironment__nin'; 'K8sVersionNin' = 'k8sVersion__nin'; 'NamesNin' = 'names__nin'; 'OsVersionNin' = 'osVersion__nin'; 'SubCategoryNin' = 'subCategory__nin'; 'GivenNameContains' = 'givenName__contains'; 'CoreCountNin' = 'coreCount__nin'; 'RangerTagKeyContains' = 'rangerTagKey__contains'; 'RangerTagsKeyValueNin' = 'rangerTagsKeyValue__nin'; 'ArchitectureNin' = 'architecture__nin'; 'IdentityAdMachineDistinguishedNameContains' = 'identityAdMachineDistinguishedName__contains'; 'AgentS1AgentLiveUpdatesVersionContains' = 'agentS1AgentLiveUpdatesVersion__contains'; 'UserPrincipalNameContains' = 'userPrincipalName__contains'; 'AgentNetworkStatusNin' = 'agentNetworkStatus__nin'; 'OsVersionContains' = 'osVersion__contains'; 'SerialNumberContains' = 'serialNumber__contains'; 'HostnamesContains' = 'hostnames__contains'; 'IdentityAdMachineMembershipContains' = 'identityAdMachineMembership__contains'; 'OtherMailsContains' = 'otherMails__contains'; 'K8sTypeNin' = 'k8sType__nin'; 'DistinguishedNameContains' = 'distinguishedName__contains'; 'ForestContains' = 'forest__contains'; 'K8sAnnotationsUnifiedKeyValueContains' = 'k8sAnnotationsUnifiedKeyValue__contains'; 'ScanStatusContains' = 'scanStatus__contains'; 'AgentVssRollbackStatusNin' = 'agentVssRollbackStatus__nin'; 'BadPasswordTimeBetween' = 'badPasswordTime__between'; 'IdentityAdUserMembershipContains' = 'identityAdUserMembership__contains'; 'AgentDvConnectivityNin' = 'agentDvConnectivity__nin'; 'DisplayNameContains' = 'displayName__contains'; 'LastModifiedTimeBetween' = 'last_modified_time__between'; 'IdContains' = 'id__contains'; 'CloudProviderAccountNameContains' = 'cloudProviderAccountName__contains'; 'InternalIpsContains' = 'internalIps__contains'; 'EppUnsupportedUnknownNin' = 'eppUnsupportedUnknown__nin'; 'DomainNin' = 'domain__nin'; 'AgentDiskMetricsVolumeTypeNin' = 'agentDiskMetricsVolumeType__nin'; 'AgentLastLoggedInUserContains' = 'agentLastLoggedInUser__contains'; 'K8sClusterIdContains' = 'k8sClusterId__contains'; 'CloudTagsKeyContains' = 'cloudTagsKey__contains'; 'TagsKeyValueNin' = 'tagsKeyValue__nin'; 'AllTagsKeyExists' = 'allTagsKey__exists'; 'ObjectCategoryNin' = 'objectCategory__nin'; 'UserAccountControlNin' = 'userAccountControl__nin'; 'AgentDiskMetricsFreePercentageGte' = 'agentDiskMetricsFreePercentage__gte'; 'AgentAgentVersionContains' = 'agentAgentVersion__contains'; 'UserPasswordExpiryTimeComputedBetween' = 'userPasswordExpiryTimeComputed__between'; 'AgentVssVolumesDiffAreaFreePercentageBetween' = 'agentVssVolumesDiffAreaFreePercentage__between'; 'UserPrincipalNameNin' = 'userPrincipalName__nin'; 'CloudProviderProjectIdContains' = 'cloudProviderProjectId__contains' }
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

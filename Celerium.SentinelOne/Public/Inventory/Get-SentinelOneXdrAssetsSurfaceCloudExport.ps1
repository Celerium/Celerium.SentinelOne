function Get-SentinelOneXdrAssetsSurfaceCloudExport {
<#
    .SYNOPSIS
        Export assets to CSV or JSON

    .DESCRIPTION
        The Get-SentinelOneXdrAssetsSurfaceCloudExport cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/surface/cloud/export endpoint (Export assets to CSV or JSON)

        Returns the results for given inventory filter in a CSV or JSON format

    .PARAMETER ExportFormat
        Export format

        Allowed values:
        'csv', 'json'

    .PARAMETER TagsKeyContains
        Free-text filter by tag key (supports multiple values)

    .PARAMETER AssetCriticalityNin
        The criticality that each asset belongs to (not in)

        Allowed values:
        'critical', 'high', 'medium', 'low', '--'

    .PARAMETER InfectionStatusNin
        The status alerts of the asset (not in)

        Allowed values:
        'Infected', 'Healthy'

    .PARAMETER StateNin
        The state of the instance (not in)

    .PARAMETER MissingCoverage
        The missing coverage for the asset

        Allowed values:
        'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

    .PARAMETER AllTagsKeyValue
        User and cloud tags

    .PARAMETER CloudProviderAccountNameNin
        The cloud provider account name (not in)

    .PARAMETER K8sRunningOnNodesContains
        Running on nodes

    .PARAMETER TagsKeyNin
        Tag Keys (not in)

    .PARAMETER CloudResourceIdContains
        The cloud resource ID

    .PARAMETER CloudProviderSubscriptionIdContains
        The cloud provider subscription ID

    .PARAMETER TagsKeyExists
        Tag Keys exists

    .PARAMETER ScanStatusNin
        The CDS malware scan status (not in)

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

    .PARAMETER CloudTagsKeyNin
        The cloud tags key (not in)

    .PARAMETER K8sRunningOnNodes
        Running on Nodes

    .PARAMETER TagsKey
        Tag Keys

    .PARAMETER State
        The state of the instance

    .PARAMETER K8sPolicyTypeContains
        Policy Type

    .PARAMETER TagsKeyNexists
        Tag Keys not exists

    .PARAMETER RiskFactorsNin
        The risk factors associated with the asset (not in)

        Allowed values:
        'Unresolved Alerts', 'High Value'

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor".

    .PARAMETER Os
        The operating system of the device

    .PARAMETER CloudProviderAccountIdContains
        The cloud provider account ID

    .PARAMETER ImageNameContains
        Free-text filter by the image name

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER SubnetsContains
        The subnets

    .PARAMETER K8sServiceTypeContains
        Service Type

    .PARAMETER InstanceRoleContains
        The instance role

    .PARAMETER ThreatDetectionStatusNin
        Threat Detection Status (not in)

    .PARAMETER ActiveCoverageNin
        The active coverage for the asset (not in)

        Allowed values:
        'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

    .PARAMETER CloudProviderProjectIdContains
        The cloud provider project ID

    .PARAMETER RegionNin
        The region (not in)

    .PARAMETER AllTagsKeyValueNin
        User and cloud tags (not in)

    .PARAMETER AllTagsKeyNin
        User and cloud tag keys (not in)

    .PARAMETER GatewayIpsContains
        The gateway IPs

    .PARAMETER CloudTagsKeyValueNin
        The cloud tags key value (not in)

    .PARAMETER Surfaces
        The Surface that each asset belongs to

        Allowed values:
        'Cloud', 'Identity', 'Network', 'Endpoint', 'Network Discovery'

    .PARAMETER ObjectCountNin
        The number of objects in the bucket (not in)

    .PARAMETER OsNameVersionNin
        The operating system name and version of the device (not in)

    .PARAMETER K8sResourceIdContains
        Kubernetes Resource ID

    .PARAMETER MissingCoverageNin
        The missing coverage for the asset (not in)

        Allowed values:
        'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

    .PARAMETER AssetStatusNin
        The status of the asset (not in)

        Allowed values:
        'Active', 'Inactive'

    .PARAMETER SortBy
        The column to sort the results by.

        Allowed values: 66 values are accepted, use tab completion to view them

    .PARAMETER StateContains
        The state

    .PARAMETER RegionContains
        The geographical area where cloud resources are hosted

    .PARAMETER DeviceReviewNin
        The asset review (not in)

        Allowed values:
        'Not Reviewed', 'Under Analysis', 'Not Trusted', 'Allowed', ''

    .PARAMETER ThreatDetectionPolicyStatus
        Threat Detection Policy

    .PARAMETER CloudProviderAccountName
        The cloud provider account name

    .PARAMETER AssetContactEmailNin
        Asset Contact Email (not in)

    .PARAMETER K8sNodeContains
        The Kubernetes node

    .PARAMETER AlertSeverity
        The severity of the alert

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER CloudTagsKeyValue
        The cloud tags key value

    .PARAMETER K8sNodeNin
        The Kubernetes Node (not in)

    .PARAMETER OsNameVersionContains
        The OS names and versions

    .PARAMETER DomainContains
        The domain

    .PARAMETER ResourceTypeNin
        The canonical name for the resource type (not in)

        Allowed values: 673 values are accepted, use tab completion to view them

    .PARAMETER GatewayMacsContains
        The gateway MACs

    .PARAMETER OsNin
        The operating system of the device (not in)

    .PARAMETER K8sClusterNin
        The Kubernetes Cluster (not in)

    .PARAMETER K8sNamespaceContains
        Namespace Name

    .PARAMETER K8sResourceId
        The Kubernetes Resource ID

    .PARAMETER AssetContactEmail
        Asset Contact Email

    .PARAMETER RiskFactors
        The risk factors associated with the asset

        Allowed values:
        'Unresolved Alerts', 'High Value'

    .PARAMETER K8sLabelsUnifiedKeyContains
        Free-text filter by Kubernetes Labels key (supports multiple values)

    .PARAMETER AssetEnvironment
        The environment that the asset exists in - AWS | Azure | GCP | Active Directory

    .PARAMETER ObjectCount
        The number of objects in the bucket

    .PARAMETER OsFamily
        The operating system family of the device

    .PARAMETER SurfacesNin
        The Surface that each asset belongs to (not in)

        Allowed values:
        'Cloud', 'Identity', 'Network', 'Endpoint', 'Network Discovery'

    .PARAMETER EncryptionType
        The encryption type

    .PARAMETER IdIn
        The ID

    .PARAMETER CloudTagsKeyValueContains
        Free-text filter by cloud tag key value (supports multiple values)

    .PARAMETER ResourceTypeContains
        The Asset Type

    .PARAMETER MemoryReadableNin
        The memory of the device in human readable format (not in)

    .PARAMETER K8sLabelsUnifiedKeyValueContains
        Free-text filter by Kubernetes Labels key value (supports multiple values)

    .PARAMETER TagsKeyValue
        Tags

    .PARAMETER SortOrder
        Sort direction

        Allowed values:
        'asc', 'desc'

    .PARAMETER K8sClusterContains
        The Kubernetes cluster

    .PARAMETER CloudProviderOrganizationUnitContains
        The cloud provider organization unit

    .PARAMETER CloudProviderOrganizationContains
        The cloud provider organization

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER K8sUpdateStrategyContains
        Update Strategy

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items.

    .PARAMETER Names
        Name

    .PARAMETER K8sCluster
        The Kubernetes Cluster

    .PARAMETER MacAddressesContains
        The MAC addresses

    .PARAMETER InstanceTypeContains
        The instance type

    .PARAMETER NameContains
        The name

    .PARAMETER K8sAnnotationsUnifiedKeyContains
        Free-text filter by Kubernetes Annotations key (supports multiple values)

    .PARAMETER OsVersion
        The operating system version of the device

    .PARAMETER ThreatDetectionStatusContains
        The threat detection status

    .PARAMETER AssetCriticality
        The criticality that each asset belongs to

        Allowed values:
        'critical', 'high', 'medium', 'low', '--'

    .PARAMETER CloudProviderAccountIdNin
        The cloud provider account id (not in)

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER K8sNode
        The Kubernetes Node

    .PARAMETER K8sClusterId
        The Kubernetes Cluster ID

    .PARAMETER AllTagsKeyNexists
        User and cloud tag keys not exists

    .PARAMETER VirtualNetworkIdContains
        The virtual network ID

    .PARAMETER InstanceIdContains
        The instance ID

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER S1UpdatedAtBetween
        The Last Seen date and time for the asset

    .PARAMETER ResourceType
        The canonical name for the resource type

        Allowed values: 673 values are accepted, use tab completion to view them

    .PARAMETER AssetEnvironmentNin
        The environment that the asset exists in - AWS | Azure | GCP | Active Directory (not in)

    .PARAMETER K8sVersionNin
        The Kubernetes Version (not in)

    .PARAMETER NamesNin
        Name (not in)

    .PARAMETER K8sDeploymentStrategyContains
        Deployment Strategy

    .PARAMETER CloudTagsKey
        The cloud tags key

    .PARAMETER CoreCount
        The number of cores

    .PARAMETER OsVersionNin
        The operating system version of the device (not in)

    .PARAMETER SubCategoryNin
        The sub-category that each resource belongs to (not in)

        Allowed values: 98 values are accepted, use tab completion to view them

    .PARAMETER K8sVersion
        The Kubernetes Version

    .PARAMETER InfectionStatus
        The status alerts of the asset

        Allowed values:
        'Infected', 'Healthy'

    .PARAMETER ActiveCoverage
        The active coverage for the asset

        Allowed values:
        'CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR'

    .PARAMETER CountsFor
        The columns for which filter count would be returned for

    .PARAMETER CoreCountNin
        The number of cores (not in)

    .PARAMETER CsvFilterId
        The ID of the CSV file to filter by

    .PARAMETER NetworkSecurityGroupsContains
        The network security group

    .PARAMETER ThreatDetectionStatus
        Threat Detection Status

    .PARAMETER ArchitectureNin
        The architecture of the device (not in)

    .PARAMETER K8sNamespace
        The Kubernetes Namespace Name

    .PARAMETER K8sType
        The Kubernetes Type

    .PARAMETER CloudProviderAccountId
        The cloud provider account id

    .PARAMETER IsRogues
        Whether the instance is a rogue or not

    .PARAMETER SubCategory
        The sub-category that each resource belongs to

        Allowed values: 98 values are accepted, use tab completion to view them

    .PARAMETER ImageIdContains
        The image ID

    .PARAMETER OsVersionContains
        The OS versions

    .PARAMETER DeviceReview
        The asset review

        Allowed values:
        'Not Reviewed', 'Under Analysis', 'Not Trusted', 'Allowed', ''

    .PARAMETER AllTagsKey
        User and cloud tag keys

    .PARAMETER HostnamesContains
        The hostnames

    .PARAMETER Limit
        Limit number of returned items (1-1000)

        Default value: 10

    .PARAMETER K8sTypeNin
        The Kubernetes Type (not in)

    .PARAMETER K8sServiceNameContains
        Service Name

    .PARAMETER K8sAnnotationsUnifiedKeyValueContains
        Free-text filter by Kubernetes Annotations key value (supports multiple values)

    .PARAMETER ScanStatusContains
        The CDS malware scan status

    .PARAMETER Architecture
        The architecture of the device

    .PARAMETER IdContains
        The ID

    .PARAMETER CloudProviderAccountNameContains
        The cloud provider account name

    .PARAMETER InternalIpsContains
        The internal IPs

    .PARAMETER SubnetIdContains
        The subnet ID

    .PARAMETER AssetStatus
        The status of the asset

        Allowed values:
        'Active', 'Inactive'

    .PARAMETER DomainNin
        The domain of the device (not in)

    .PARAMETER K8sClusterIdContains
        Kubernetes Cluster ID

    .PARAMETER CloudTagsKeyContains
        Free-text filter by cloud tag key (supports multiple values)

    .PARAMETER TagsKeyValueNin
        Tags (not in)

    .PARAMETER AllTagsKeyExists
        User and cloud tag keys exists

    .PARAMETER Domain
        The domain of the device

    .PARAMETER OsFamilyNin
        The operating system family of the device (not in)

    .PARAMETER ScanStatus
        The CDS malware scan status

    .PARAMETER OsNameVersion
        The operating system name and version of the device

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrAssetsSurfaceCloudExport -ExportFormat 'csv'

        Returns the result of the /web/api/v2.1/xdr/assets/surface/cloud/export endpoint

    .EXAMPLE
        Get-SentinelOneXdrAssetsSurfaceCloudExport -ExportFormat 'csv' -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/xdr/assets/surface/cloud/export endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneXdrAssetsSurfaceCloudExport -ExportFormat 'csv' -AllResults

        Returns every item from the /web/api/v2.1/xdr/assets/surface/cloud/export endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/assets/surface/cloud/export
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsSurfaceCloudExport.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrAssetsSurfaceCloudExport')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('csv', 'json')]
        [string]$ExportFormat,

        [Parameter(Mandatory = $false)]
        [Alias('tagsKey__contains')]
        [string[]]$TagsKeyContains,

        [Parameter(Mandatory = $false)]
        [Alias('assetCriticality__nin')]
        [ValidateSet('critical', 'high', 'medium', 'low', '--')]
        [string[]]$AssetCriticalityNin,

        [Parameter(Mandatory = $false)]
        [Alias('infectionStatus__nin')]
        [ValidateSet('Infected', 'Healthy')]
        [string[]]$InfectionStatusNin,

        [Parameter(Mandatory = $false)]
        [Alias('state__nin')]
        [string[]]$StateNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR')]
        [string[]]$MissingCoverage,

        [Parameter(Mandatory = $false)]
        [string[]]$AllTagsKeyValue,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderAccountName__nin')]
        [string[]]$CloudProviderAccountNameNin,

        [Parameter(Mandatory = $false)]
        [Alias('k8sRunningOnNodes__contains')]
        [string[]]$K8sRunningOnNodesContains,

        [Parameter(Mandatory = $false)]
        [Alias('tagsKey__nin')]
        [string[]]$TagsKeyNin,

        [Parameter(Mandatory = $false)]
        [Alias('cloudResourceId__contains')]
        [string[]]$CloudResourceIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderSubscriptionId__contains')]
        [string[]]$CloudProviderSubscriptionIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('tagsKey__exists')]
        [string[]]$TagsKeyExists,

        [Parameter(Mandatory = $false)]
        [Alias('scanStatus__nin')]
        [string[]]$ScanStatusNin,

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
        [Alias('cloudTagsKey__nin')]
        [string[]]$CloudTagsKeyNin,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sRunningOnNodes,

        [Parameter(Mandatory = $false)]
        [string[]]$TagsKey,

        [Parameter(Mandatory = $false)]
        [string[]]$State,

        [Parameter(Mandatory = $false)]
        [Alias('k8sPolicyType__contains')]
        [string[]]$K8sPolicyTypeContains,

        [Parameter(Mandatory = $false)]
        [Alias('tagsKey__nexists')]
        [string[]]$TagsKeyNexists,

        [Parameter(Mandatory = $false)]
        [Alias('riskFactors__nin')]
        [ValidateSet('Unresolved Alerts', 'High Value')]
        [string[]]$RiskFactorsNin,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 10000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [string[]]$Os,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderAccountId__contains')]
        [string[]]$CloudProviderAccountIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('imageName__contains')]
        [string[]]$ImageNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [Alias('subnets__contains')]
        [string[]]$SubnetsContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sServiceType__contains')]
        [string[]]$K8sServiceTypeContains,

        [Parameter(Mandatory = $false)]
        [Alias('instanceRole__contains')]
        [string[]]$InstanceRoleContains,

        [Parameter(Mandatory = $false)]
        [Alias('threatDetectionStatus__nin')]
        [string[]]$ThreatDetectionStatusNin,

        [Parameter(Mandatory = $false)]
        [Alias('activeCoverage__nin')]
        [ValidateSet('CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR')]
        [string[]]$ActiveCoverageNin,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderProjectId__contains')]
        [string[]]$CloudProviderProjectIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('region__nin')]
        [string[]]$RegionNin,

        [Parameter(Mandatory = $false)]
        [Alias('allTagsKeyValue__nin')]
        [string[]]$AllTagsKeyValueNin,

        [Parameter(Mandatory = $false)]
        [Alias('allTagsKey__nin')]
        [string[]]$AllTagsKeyNin,

        [Parameter(Mandatory = $false)]
        [Alias('gatewayIps__contains')]
        [string[]]$GatewayIpsContains,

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
        [Alias('osNameVersion__nin')]
        [string[]]$OsNameVersionNin,

        [Parameter(Mandatory = $false)]
        [Alias('k8sResourceId__contains')]
        [string[]]$K8sResourceIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('missingCoverage__nin')]
        [ValidateSet('CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR')]
        [string[]]$MissingCoverageNin,

        [Parameter(Mandatory = $false)]
        [Alias('assetStatus__nin')]
        [ValidateSet('Active', 'Inactive')]
        [string[]]$AssetStatusNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('s1GroupName', 'k8sCwsEnabled', 'k8sNamespace', 'k8sType', 'cloudProviderUrlString', 's1OnboardedAccountName', 'cloudProviderProjectId', 'category', 's1UpdatedAt', 'realtimeMalwareProtectionEnabledTime', 's1GroupId', 's1OnboardedScopeLevel', 'createdTime', 'cloudProviderAccountId', 'isRogue', 'cloudProviderAccountName', 'subCategory', 'k8sHelperAgentDeployed', 'cloudProviderResourceGroup', 's1OnboardedScopeId', 'deviceReview', 'region', 'cloudProviderOrganization', 'virtualNetworkId', 's1ManagementId', 'name', 'k8sCluster', 'k8sCnsEnabled', 'instanceType', 'state', 's1OnboardedAccountId', 'assetCriticality', 's1ScopePath', 'cloudResourceUid', 's1OnboardedScopePath', 's1OnboardedGroupName', 'k8sNode', 'cloudProviderSubscriptionId', 'instanceId', 'imageId', 'k8sClusterId', 'cloudResourceId', 'cloudProviderOrganizationUnit', 'cloudProviderOrganizationUnitPath', 's1OnboardedSiteName', 's1ScopeId', 'k8sResourceId', 'policyDocument', 'assetContactEmail', 'assetStatus', 's1ScopeType', 'assetEnvironment', 'objectCount', 'resourceType', 's1OnboardedGroupId', 's1SiteId', 's1AccountId', 'id', 's1SiteName', 'allowsUnencryptedObjectUploads', 's1AccountName', 'k8sVersion', 'infectionStatus', 's1ScopeLevel', 's1OnboardedSiteId', 'instanceRole')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [Alias('state__contains')]
        [string[]]$StateContains,

        [Parameter(Mandatory = $false)]
        [Alias('region__contains')]
        [string[]]$RegionContains,

        [Parameter(Mandatory = $false)]
        [Alias('deviceReview__nin')]
        [ValidateSet('Not Reviewed', 'Under Analysis', 'Not Trusted', 'Allowed', '')]
        [string[]]$DeviceReviewNin,

        [Parameter(Mandatory = $false)]
        [string[]]$ThreatDetectionPolicyStatus,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudProviderAccountName,

        [Parameter(Mandatory = $false)]
        [Alias('assetContactEmail__nin')]
        [string[]]$AssetContactEmailNin,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNode__contains')]
        [string[]]$K8sNodeContains,

        [Parameter(Mandatory = $false)]
        [string[]]$AlertSeverity,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudTagsKeyValue,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNode__nin')]
        [string[]]$K8sNodeNin,

        [Parameter(Mandatory = $false)]
        [Alias('osNameVersion__contains')]
        [string[]]$OsNameVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('domain__contains')]
        [string[]]$DomainContains,

        [Parameter(Mandatory = $false)]
        [Alias('resourceType__nin')]
        [ValidateSet('Access Control and Surveillance System', 'Access Point', 'AD Certificate', 'AD Certificate Authority', 'AD Certificate Template', 'AD Containers', 'AD DNS Zone', 'AD Domain', 'AD GPO', 'AD Group', 'AD OU', 'AD Security Principals', 'AD Service Account', 'AD User', 'Alarm', 'Alibaba Account', 'Alibaba Action Trail', 'Alibaba Anti DDOS Domain Log Status', 'Alibaba Application Load Balancer', 'Alibaba Application Load Balancer Listener', 'Alibaba Auto Scaling Configuration', 'Alibaba Auto Scaling Group', 'Alibaba Auto Scaling Image', 'Alibaba Bucket', 'Alibaba Bucket Policy', 'Alibaba Container Registry', 'Alibaba Container Repository', 'Alibaba ECS Disk', 'Alibaba ECS Instance', 'Alibaba ECS Network Interface', 'Alibaba Folder', 'Alibaba Kubernetes Cluster', 'Alibaba Management', 'Alibaba Network Load Balancer', 'Alibaba Network Load Balancer Listener', 'Alibaba RAM Access Key', 'Alibaba RAM Group', 'Alibaba RAM Password Policy', 'Alibaba RAM Policy', 'Alibaba RAM Role', 'Alibaba RAM User', 'Alibaba RDS Instance', 'Alibaba Security Center Agent Status', 'Alibaba Security Center Antivirus Config', 'Alibaba Security Center Vulnerability Config', 'Alibaba Security Center WebShell Configuration', 'Alibaba Security Group', 'Alibaba Server Load Balancer', 'Alibaba Server Load Balancer Listener', 'Alibaba VPC', 'Alibaba VPC Flow Log', 'Alibaba Web Application Firewall Domain Log Status', 'Amplifier', 'AV Solution', 'AWS Access Analyzer', 'AWS Account', 'AWS ACM Certificate', 'AWS API Gateway API', 'AWS API Gateway API Stage', 'AWS API Gateway Client Certificate', 'AWS API Gateway Domain', 'AWS API Gateway Rest API', 'AWS API Gateway Rest API Resource', 'AWS API Gateway Rest API Stage', 'AWS API Gateway Rest Domain', 'AWS Athena WorkGroup', 'AWS AutoScaling Launch Configuration', 'AWS Auto Scaling Group', 'AWS Backup Vault', 'AWS Bedrock Agent', 'AWS Bedrock Agent Version', 'AWS Bedrock Batch Inference Job', 'AWS Bedrock Custom Model', 'AWS Bedrock Guardrail', 'AWS Bedrock Knowledge Base', 'AWS Bedrock Knowledge Base Data Source', 'AWS Bedrock Model Customization Job', 'AWS Bedrock Model Invocation Logging Config', 'AWS Bedrock Prompt', 'AWS Bedrock Prompt Flows', 'AWS Budgets', 'AWS Classic Load Balancer', 'AWS CloudFormation Stack', 'AWS CloudFront Distribution', 'AWS CloudFront Distribution Origin', 'AWS CloudTrail Event Selectors', 'AWS CloudTrail Trail', 'AWS CloudWatch Alarm', 'AWS CloudWatch Log Group', 'AWS CloudWatch Metric Filter', 'AWS Config Recorder', 'AWS Config Recorder Status', 'AWS Container Registry ECR', 'AWS Container Repository', 'AWS Cost Explorer', 'AWS DAX Cluster', 'AWS DMS Certificate', 'AWS DMS Replication Instance', 'AWS Document DB Cluster', 'AWS Document DB SnapShot Cluster', 'AWS DynamoDB Backup', 'AWS DynamoDB Table', 'AWS EBS Snapshot', 'AWS EBS Volume', 'AWS EBS Volume Encryption Account Setting', 'AWS ECS Cluster', 'AWS ECS Container', 'AWS ECS Service', 'AWS ECS Task', 'AWS ECS Task Definition', 'AWS ECS Node', 'AWS EC2 Elastic IP', 'AWS EC2 Instance', 'AWS EC2 Key Pair', 'AWS EC2 Network Interface', 'AWS EC2 Security Group', 'AWS Egress Only Internet Gateways', 'AWS Elasticsearch Domain', 'AWS Elastic BeanStalk Configuration Setting', 'AWS Elastic BeanStalk Environment', 'AWS Elastic Cache Cluster', 'AWS Elastic File System', 'AWS Elastic Load Balancer', 'AWS Elastic Load Balancer Listener', 'AWS Elastic Loadbalancer Listener Rule', 'AWS ELBv2 Target Group', 'AWS ELBv2 Target Group Health', 'AWS EMR Cluster', 'AWS EMR Cluster Security Configuration', 'AWS FSx File System', 'AWS Fargate Profile', 'AWS Glue Database', 'AWS Glue Security Configuration', 'AWS IAM Account Summary', 'AWS IAM Group', 'AWS IAM Inline Policy', 'AWS IAM Password Policy', 'AWS IAM Permission Boundary', 'AWS IAM Policy', 'AWS IAM Role', 'AWS IAM Server Certificate', 'AWS IAM User', 'AWS IAM User Access Key', 'AWS IAM User SSH Key', 'AWS IAM Virtual MFA Device', 'AWS Identity Center Group', 'AWS Identity Center Instance', 'AWS Identity Center User', 'AWS Kafka Cluster', 'AWS Kinesis Firehose Stream', 'AWS Kinesis Stream', 'AWS Kubernetes Cluster EKS', 'AWS KMS Key', 'AWS KMS Key Policy', 'AWS Lambda Function', 'AWS Lambda Layer', 'AWS Lightsail Bucket', 'AWS Lightsail Database', 'AWS Lightsail Instance', 'AWS Lightsail Instance Alarm', 'AWS Lightsail Load Balancers', 'AWS Machine Image', 'AWS MemoryDB Cluster', 'AWS MQ Broker', 'AWS MWAA Environment', 'AWS Neptune DB Cluster', 'AWS Neptune DB Cluster Parameter Group', 'AWS OpenSearch Domain', 'AWS Organization', 'AWS Organizational Unit', 'AWS Permission Set', 'AWS RDS Cluster', 'AWS RDS Cluster Parameter', 'AWS RDS Cluster Snapshot', 'AWS RDS Instance', 'AWS RDS Parameter', 'AWS RDS Snapshot', 'AWS Redshift Cluster', 'AWS Redshift Cluster Parameter', 'AWS Redshift Reserved Node', 'AWS Root Organizational Unit', 'AWS Route53 Domain', 'AWS Route53 Record Value', 'AWS S3 Bucket', 'AWS SageMaker Compilation Jobs', 'AWS SageMaker Endpoint', 'AWS SageMaker Endpoint Config', 'AWS SageMaker Hyper Parameter Tuning Job', 'AWS SageMaker Inference Recommender', 'AWS SageMaker Instance', 'AWS SageMaker Labeling Job', 'AWS SageMaker Model', 'AWS SageMaker Model Package', 'AWS SageMaker Processing Jobs', 'AWS SageMaker Shadow Test', 'AWS SageMaker Training Job', 'AWS SageMaker Transformation Jobs', 'AWS Secrets Manager', 'AWS SNS Topic', 'AWS SQS Queue', 'AWS Shield Emergency Contact', 'AWS Shield Protection', 'AWS Shield Subscription', 'AWS SSM Association', 'AWS SSM Instance Information', 'AWS SSM Parameter', 'AWS Transfer Server', 'AWS Trusted Advisor', 'AWS Virtual Private Cloud', 'AWS VPC Accepter Peering Connection', 'AWS VPC Endpoint', 'AWS VPC Flow Log', 'AWS VPC Internet Gateway', 'AWS VPC NAT Gateway', 'AWS VPC Network ACL', 'AWS VPC Peering Connection', 'AWS VPC Requester Peering Connection', 'AWS VPC Route Table', 'AWS VPC Subnet', 'AWS VPC Transit Gateway', 'AWS VPN Connection', 'AWS VPN Gateway', 'AWS WAF ACL', 'AWS WAF Regional', 'AWS WorkSpaces Directory', 'AWS WorkSpaces Group', 'AWS WorkSpaces Space', 'AWS XRay Encryption Config', 'Azure Activity Log Alert', 'Azure Advisor', 'Azure AI Content Filter Policy', 'Azure AI Custom Vision Service', 'Azure AI Deployment', 'Azure AI Face API Service', 'Azure AI Service', 'Azure AI Service Multi Account', 'Azure AI Speech Service', 'Azure AI Translator Service', 'Azure All Activity Log Alert', 'Azure All Defender For Cloud Pricing Configurations', 'Azure All Defender For Cloud Settings', 'Azure Api Management Named Value', 'Azure Api Management Service', 'Azure Api Management Service Backend', 'Azure Api Management Service Portal Setting', 'Azure App Configuration Store', 'Azure Application Gateway', 'Azure Application Gateway Web Application Firewall Policy', 'Azure App Registration', 'Azure App Service Certificate', 'Azure App Service Plan', 'Azure App Service Web App', 'Azure App Service Web App Auth Settings', 'Azure App Service Web App Configuration', 'Azure App Service Web App Slot', 'Azure Authorization Policy', 'Azure Automation Account', 'Azure Automation Account Variable', 'Azure Backend Address Pool', 'Azure Blob Container', 'Azure Blob Service', 'Azure Bot Service', 'Azure CDN Endpoint', 'Azure CDN Profile', 'Azure Classic Front Door', 'Azure Computer Vision Service', 'Azure Container Instance', 'Azure Container App', 'Azure Container Registry', 'Azure Container Repository', 'Azure Content Safety Service', 'Azure Cosmos DB Account', 'Azure Cosmos DB Account Advanced Threat Protection', 'Azure Cost Management and Billing', 'Azure Data Factory', 'Azure Data Factory Integration Runtime', 'Azure Data Factory Linked Service', 'Azure Defender For Cloud Auto Provisioning Setting', 'Azure Defender For Cloud Pricing Configurations', 'Azure Defender For Cloud Settings', 'Azure Diagnostic Setting', 'Azure Directory Role Definition', 'Azure Directory Role Assignment', 'Azure Disk', 'Azure DNS Record Set', 'Azure DNS Record Value', 'Azure DNS Zone', 'Azure Document Intelligence', 'Azure Frontend IP Configuration', 'Azure Front Door Web Application Firewall Policy', 'Azure Health Insights', 'Azure Health Probe', 'Azure IAM Custom Role', 'Azure IAM Role', 'Azure Identity', 'Azure Immersive Reader Service', 'Azure Inbound NAT Rule', 'Azure Key Vault', 'Azure Key Vault Certificate', 'Azure Key Vault Key', 'Azure Key Vault Secret', 'Azure Kubernetes Cluster AKS', 'Azure Kubernetes Cluster Upgrade Profile', 'Azure Language Service', 'Azure Load Balancer', 'Azure Load Balancing Rule', 'Azure Log Profile', 'Azure Machine Learning Workspace', 'Azure Management Group', 'Azure MariaDB Server Security Policy', 'Azure Maria DB Server', 'Azure MySQL Database', 'Azure MySQL Flexible Server', 'Azure MySQL Flexible Server Firewall Rule', 'Azure MySQL Server', 'Azure MySQL Server Firewall Rule', 'Azure MySQL Server Security Alert Policy', 'Azure NAT Gateway', 'Azure Network Interface', 'Azure Network Security Group', 'Azure Network Watcher', 'Azure Network Watcher Flow Log', 'Azure OpenAI Account', 'Azure Outbound Rule', 'Azure Postgres Database', 'Azure Postgres Flexible Server', 'Azure Postgres Flexible Server All Parameters', 'Azure Postgres Flexible Server Firewall Rule', 'Azure Postgres Flexible Server Parameter', 'Azure Postgres Server', 'Azure Postgres Server All Parameters', 'Azure Postgres Server Firewall Rule', 'Azure Postgres Server Parameter', 'Azure Postgres Server Security Alert Policy', 'Azure Private Endpoint', 'Azure Private Endpoint Connection', 'Azure Private Link', 'Azure Public IP Address', 'Azure Queue', 'Azure Redis Cache', 'Azure Resource Group', 'Azure Role Assignment', 'Azure Route Table', 'Azure Scale Set Virtual Machine', 'Azure Scale Set Virtual Machine Extension', 'Azure Security Contact', 'Azure Security Rule', 'Azure Service Principal', 'Azure SQL Advanced Threat Protection Setting', 'Azure SQL Blob Auditing Policy', 'Azure SQL Database', 'Azure SQL Database Blob Auditing Policy', 'Azure SQL Database Security Alert Policy', 'Azure SQL Managed Instance', 'Azure SQL Managed Instance Security Alert', 'Azure SQL Managed Instance vulnerability assessment', 'Azure SQL Server', 'Azure SQL Server Blob Auditing Policy', 'Azure SQL Server ENCRYPTION Protector', 'Azure SQL Server Firewall Rule', 'Azure SQL Server Vulnerability assessment', 'Azure SQL Vulnerability assessment setting', 'Azure Static Web App', 'Azure Storage Account', 'Azure Storage Account Blob All Diagnostic Setting', 'Azure Storage Account Queue All Diagnostic Setting', 'Azure Storage Account Table', 'Azure Storage Account Table All Diagnostic Setting', 'Azure Subnet', 'Azure Subscription', 'Azure Subscription Geolocations', 'Azure Synapse Sql Pool', 'Azure Synapse Sql Pool Vulnerability Assessment', 'Azure Synapse Workspace', 'Azure Synapse Workspace Sql Server Tls Setting', 'Azure Tenant', 'Azure Traffic Manager', 'Azure User', 'Azure User Group', 'Azure User Registration Details', 'Azure Virtual Machine', 'Azure Virtual Machine Extension', 'Azure Virtual Machine Scale Set', 'Azure Virtual Network', 'Azure Virtual Network Gateway', 'Camera', 'Cameras and Vision Platforms', 'Car Multimedia', 'Clocks and NTP Servers', 'Cloud Endpoint', 'Cloud NAT', 'Cloud Router', 'Conferencing Solution', 'Container Image', 'Container Image Tag', 'Container Registry', 'Container Repository', 'Copier', 'Developer Repository', 'DigitalOcean App', 'DigitalOcean CDN Endpoint', 'DigitalOcean Container Registry', 'DigitalOcean Container Repository', 'DigitalOcean Database', 'DigitalOcean Database Cluster', 'DigitalOcean Database User', 'DigitalOcean Domain', 'DigitalOcean Domain Record', 'DigitalOcean Domain Record Value', 'DigitalOcean Droplet', 'DigitalOcean Droplet Backup', 'DigitalOcean Droplet Snapshot', 'DigitalOcean Firewall', 'DigitalOcean Kubernetes Cluster', 'DigitalOcean Kubernetes Node', 'DigitalOcean Kubernetes Node Pool', 'DigitalOcean Load Balancer', 'DigitalOcean Reserved IP', 'DigitalOcean SSH Key', 'DigitalOcean Volume', 'DigitalOcean Volume Snapshot', 'DigitalOcean VPC', 'Dynamic Admission Controller', 'Doorbell', 'DVR', 'eBook', 'Embedded', 'Enterprise IoT', 'Entra ID Group', 'Entra ID User', 'Extender', 'External DNS Hosted Zone', 'External DNS Name', 'External DNS Value', 'Fire Detection and Access Control', 'Gaming Console', 'Gateway', 'GCP API Key', 'GCP Artifact Registry', 'GCP Artifact Repository', 'GCP BigQuery Dataset', 'GCP Bigtable Instance', 'GCP Bigtable Instance Cluster', 'GCP Cloud Armor Security Policy', 'GCP Cloud Deploy Delivery Pipeline', 'GCP Cloud Deploy Target', 'GCP Cloud Function', 'GCP Cloud Run Job', 'GCP Cloud Run Revision', 'GCP Cloud Run Service', 'GCP Cloud Storage', 'GCP Composer Environment', 'GCP Compute Auto Scaler', 'GCP Compute Disk', 'GCP Compute Image', 'GCP Compute Instance', 'GCP Compute Instance Group', 'GCP Compute Instance Group Manager', 'GCP Compute Instance Template', 'GCP Compute Snapshot', 'GCP Container Registry', 'GCP Container Repository', 'GCP Data Fusion Instance', 'GCP Dataflow Job', 'GCP Dataplex Lake', 'GCP Dataplex Lake Zone', 'GCP Dataproc Cluster', 'GCP Deployment Manager Deployment', 'GCP Deployment Manifest', 'GCP DNS Policy', 'GCP DNS Record Set', 'GCP DNS Record Value', 'GCP DNS Zone', 'GCP Filestore Backup', 'GCP Filestore Instance', 'GCP Filestore Instance Snapshot', 'GCP Firestore Database', 'GCP Folder', 'GCP IAM Group', 'GCP IAM Member', 'GCP IAM Role', 'GCP IAM Role Assignment', 'GCP IAM Service Account', 'GCP IAM Service Account Key', 'GCP KMS Crypto Key', 'GCP KMS Key Ring', 'GCP Kubernetes Cluster GKE', 'GCP Kubernetes Engine Node Pool', 'GCP Load Balancer Backend Bucket', 'GCP Load Balancer Backend Service', 'GCP Load Balancer Forwarding Rule', 'GCP Load Balancer SSL Policy', 'GCP Load Balancer Target HTTPS Proxy', 'GCP Load Balancer Target HTTP Proxy', 'GCP Load Balancer URL Map', 'GCP Logging Sink', 'GCP MemoryStore Memcached Instance', 'GCP MemoryStore Redis Instance', 'GCP Organization', 'GCP Project', 'GCP Pub Sub Subscription', 'GCP Pub Sub Topic', 'GCP Secret Manager Secret', 'GCP Spanner Database', 'GCP Spanner Instance', 'GCP Spanner Instance Backup', 'GCP Spanner Instance Config', 'GCP SQL Instance', 'GCP SQL User', 'GCP Vertex AI Batch Prediction', 'GCP Vertex AI Custom Jobs', 'GCP Vertex AI Dataset', 'GCP Vertex AI Deployment Resource Pool', 'GCP Vertex AI Endpoint', 'GCP Vertex AI Hyper Parameter Tuning Jobs', 'GCP Vertex AI Metadata', 'GCP Vertex AI Models Registry', 'GCP Vertex AI Notebook Instance', 'GCP Vertex AI Persistent Resources', 'GCP Vertex AI Tensorboard Instance', 'GCP Vertex AI Training Pipeline', 'GCP Vertex AI Vector Search Indexes', 'GCP Vertex AI Vector Search Index Endpoint', 'GCP VPC Firewall', 'GCP VPC Firewall Network Tag', 'GCP VPC Network', 'GCP VPC Sub Network', 'Google Cloud Billing', 'Google Cloud Cost Management', 'Google Cloud Recommender', 'Google My Drive', 'Google Shared Drive', 'Health Monitor', 'Home Assistant', 'Home Hub', 'Hub', 'ID Card Printer', 'IP Phone', 'Kubernetes Cluster Role', 'Kubernetes Cluster Role Binding', 'Kubernetes Config Map', 'Kubernetes CronJob', 'Kubernetes Daemon Set', 'Kubernetes Deployment', 'Kubernetes Group', 'Kubernetes Job', 'Kubernetes Namespace', 'Kubernetes Network Policy', 'Kubernetes Persistent Volume', 'Kubernetes Replica Set', 'Kubernetes Role', 'Kubernetes Role Binding', 'Kubernetes Secret', 'Kubernetes Service', 'Kubernetes Service Account', 'Kubernetes Stateful Set', 'Kubernetes User', 'Kubernetes Volume', 'Kubernetes Node', 'K8s Cluster Node', 'K8s Pod', 'Lighting Solution', 'Light Bulb', 'Light Controller', 'Linux desktop', 'Linux laptop', 'Linux Server', 'Linux workstation', 'macOS desktop', 'macOS laptop', 'macOS Server', 'macOS workstation', 'Mesh', 'Microsoft 365 OneDrive', 'Mobile', 'NAS', 'Network Device', 'Network Storage', 'Okta User', 'Okta Group', 'Oracle Compartment', 'Oracle Tenant', 'Oracle Artifact', 'Oracle Artifact Repository', 'Oracle Authentication Policy', 'Oracle Block Volume', 'Oracle Block Volume Backup', 'Oracle Boot Volume', 'Oracle Boot Volume Backup', 'Oracle Bucket', 'Oracle Cloud Guard Config', 'Oracle Compute Instance', 'Oracle Container Registry', 'Oracle Container Repository', 'Oracle Customer Secret Key', 'Oracle Database', 'Oracle Database Home', 'Oracle DNS Zone', 'Oracle Event Rule', 'Oracle File System', 'Oracle File System Export', 'Oracle File System Export Options', 'Oracle Group', 'Oracle IAM Role', 'Oracle Instance Pool', 'Oracle Kubernetes Cluster', 'Oracle Kubernetes Node Pool', 'Oracle Load Balancer', 'Oracle Log', 'Oracle Log Group', 'Oracle Network Load Balancer', 'Oracle Network Security Group', 'Oracle Policy', 'Oracle Reserved IP', 'Oracle Security List', 'Oracle Subnet', 'Oracle User', 'Oracle User API Key', 'Oracle User Auth Token', 'Oracle VCN', 'Oracle VNIC', 'Oracle VNIC Attachment', 'Oracle Volume Backup Policy', 'Oracle Zone Record', 'Oracle Zone Record Value', 'Organization Repository', 'Ping ID User', 'Ping ID Group', 'Phone Adapter', 'Physical Server', 'POS solutions', 'Printer', 'Radio', 'Receiver', 'Repository', 'Router', 'Safety, Security and Communication System', 'Security', 'Self Managed Kubernetes Cluster', 'Server Infrastructure', 'Set Top Boxes', 'Smart Home', 'Smart Office', 'Smart Plug', 'Smart TV', 'Smart Watch', 'Snowflake Database', 'Solar Energy Solution', 'Speaker', 'Static Admission Controller', 'Storage', 'Streamer', 'Subnet', 'Surveillance System', 'Switch', 'Tablet', 'Touchscreens and control System', 'TV Tuner', 'Unknown Device', 'Unknown Server', 'Unknown workstation', 'UPS', 'User', 'Vacuum', 'Video', 'Virtual Desktop Interface', 'Virtual Network Peering', 'Virtual Server', 'Water Control', 'Windows desktop', 'Windows laptop', 'Windows Server', 'Windows workstation')]
        [string[]]$ResourceTypeNin,

        [Parameter(Mandatory = $false)]
        [Alias('gatewayMacs__contains')]
        [string[]]$GatewayMacsContains,

        [Parameter(Mandatory = $false)]
        [Alias('os__nin')]
        [string[]]$OsNin,

        [Parameter(Mandatory = $false)]
        [Alias('k8sCluster__nin')]
        [string[]]$K8sClusterNin,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNamespace__contains')]
        [string[]]$K8sNamespaceContains,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sResourceId,

        [Parameter(Mandatory = $false)]
        [string[]]$AssetContactEmail,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Unresolved Alerts', 'High Value')]
        [string[]]$RiskFactors,

        [Parameter(Mandatory = $false)]
        [Alias('k8sLabelsUnifiedKey__contains')]
        [string[]]$K8sLabelsUnifiedKeyContains,

        [Parameter(Mandatory = $false)]
        [string[]]$AssetEnvironment,

        [Parameter(Mandatory = $false)]
        [int64[]]$ObjectCount,

        [Parameter(Mandatory = $false)]
        [string[]]$OsFamily,

        [Parameter(Mandatory = $false)]
        [Alias('surfaces__nin')]
        [ValidateSet('Cloud', 'Identity', 'Network', 'Endpoint', 'Network Discovery')]
        [string[]]$SurfacesNin,

        [Parameter(Mandatory = $false)]
        [string[]]$EncryptionType,

        [Parameter(Mandatory = $false)]
        [Alias('id__in')]
        [string[]]$IdIn,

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
        [string[]]$TagsKeyValue,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [Alias('k8sCluster__contains')]
        [string[]]$K8sClusterContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderOrganizationUnit__contains')]
        [string[]]$CloudProviderOrganizationUnitContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderOrganization__contains')]
        [string[]]$CloudProviderOrganizationContains,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [Alias('k8sUpdateStrategy__contains')]
        [string[]]$K8sUpdateStrategyContains,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [string[]]$Names,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sCluster,

        [Parameter(Mandatory = $false)]
        [Alias('macAddresses__contains')]
        [string[]]$MacAddressesContains,

        [Parameter(Mandatory = $false)]
        [Alias('instanceType__contains')]
        [string[]]$InstanceTypeContains,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sAnnotationsUnifiedKey__contains')]
        [string[]]$K8sAnnotationsUnifiedKeyContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OsVersion,

        [Parameter(Mandatory = $false)]
        [Alias('threatDetectionStatus__contains')]
        [string[]]$ThreatDetectionStatusContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('critical', 'high', 'medium', 'low', '--')]
        [string[]]$AssetCriticality,

        [Parameter(Mandatory = $false)]
        [Alias('cloudProviderAccountId__nin')]
        [string[]]$CloudProviderAccountIdNin,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sNode,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sClusterId,

        [Parameter(Mandatory = $false)]
        [Alias('allTagsKey__nexists')]
        [string[]]$AllTagsKeyNexists,

        [Parameter(Mandatory = $false)]
        [Alias('virtualNetworkId__contains')]
        [string[]]$VirtualNetworkIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('instanceId__contains')]
        [string[]]$InstanceIdContains,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [Alias('s1UpdatedAt__between')]
        [string]$S1UpdatedAtBetween,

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
        [Alias('k8sDeploymentStrategy__contains')]
        [string[]]$K8sDeploymentStrategyContains,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudTagsKey,

        [Parameter(Mandatory = $false)]
        [int64[]]$CoreCount,

        [Parameter(Mandatory = $false)]
        [Alias('osVersion__nin')]
        [string[]]$OsVersionNin,

        [Parameter(Mandatory = $false)]
        [Alias('subCategory__nin')]
        [ValidateSet('All', 'Access Key and Secret', 'Access Management', 'Account', 'Account Group', 'AD Objects', 'Administrative Unit', 'Admission Controller', 'AI Service', 'AI Infrastructure', 'Analytics', 'API Gateway', 'Audio Visual', 'Audit Log', 'Backup', 'Block', 'Block Storage', 'Bucket', 'Cache', 'Certificate', 'CI CD', 'Cost Management and Optimization', 'Cluster', 'Code Repository', 'Configuration Policy', 'Container', 'Container Host', 'Container Management', 'Content Delivery Network', 'Database', 'Data Pipeline', 'Desktop', 'Developer Tool', 'Domain Name Service', 'ECS Workload', 'Embedded', 'Energy', 'Fargate', 'File', 'File Storage', 'Firewall', 'Function', 'Gaming', 'Gateway', 'Infrastructure as Code', 'IAM Policy', 'IP Phone', 'Image', 'Key-Value Store', 'Kubernetes Network', 'Kubernetes Secret', 'Kubernetes Storage', 'Kubernetes Workload', 'Laptop', 'Load Balancer', 'Machine Learning', 'Medical Device', 'Mobile', 'Monitoring and Logging', 'Namespace', 'Network Access Control', 'Network Device', 'Network Interface', 'Network Security Group', 'Network', 'Non-Relational Database - NoSQL', 'Notification Service', 'Object', 'Object Storage', 'Other Device', 'Other Server', 'Other Workstation', 'Payment System', 'Peering', 'Physical Server', 'Printer', 'Queuing Service', 'Relational Database - SQL', 'Repository', 'Resource Management', 'Role', 'Roles & Permissions', 'SaaS', 'Secret', 'Security', 'Security Management', 'Serverless Function', 'Server Infrastructure', 'Service Account', 'Smart Office', 'Smart Watch', 'Storage', 'UMPC', 'Users and Groups', 'Video', 'Virtual Disk', 'Virtual Machine', 'Virtual Network')]
        [string[]]$SubCategoryNin,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sVersion,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Infected', 'Healthy')]
        [string[]]$InfectionStatus,

        [Parameter(Mandatory = $false)]
        [ValidateSet('CWS', 'CDS', 'EPP', 'Ranger Insights', 'RAD', 'ISPM', 'Data Classification', 'CNS KSPM', 'CNS VM Scan', 'CNS Secret Scan', 'CNS IaC Scan', 'CNS Image Scan', 'CNS Detect', 'CNS Remediate', 'IDR')]
        [string[]]$ActiveCoverage,

        [Parameter(Mandatory = $false)]
        [string[]]$CountsFor,

        [Parameter(Mandatory = $false)]
        [Alias('coreCount__nin')]
        [int64[]]$CoreCountNin,

        [Parameter(Mandatory = $false)]
        [int64]$CsvFilterId,

        [Parameter(Mandatory = $false)]
        [Alias('networkSecurityGroups__contains')]
        [string[]]$NetworkSecurityGroupsContains,

        [Parameter(Mandatory = $false)]
        [string[]]$ThreatDetectionStatus,

        [Parameter(Mandatory = $false)]
        [Alias('architecture__nin')]
        [string[]]$ArchitectureNin,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sNamespace,

        [Parameter(Mandatory = $false)]
        [string[]]$K8sType,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudProviderAccountId,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsRogues,

        [Parameter(Mandatory = $false)]
        [ValidateSet('All', 'Access Key and Secret', 'Access Management', 'Account', 'Account Group', 'AD Objects', 'Administrative Unit', 'Admission Controller', 'AI Service', 'AI Infrastructure', 'Analytics', 'API Gateway', 'Audio Visual', 'Audit Log', 'Backup', 'Block', 'Block Storage', 'Bucket', 'Cache', 'Certificate', 'CI CD', 'Cost Management and Optimization', 'Cluster', 'Code Repository', 'Configuration Policy', 'Container', 'Container Host', 'Container Management', 'Content Delivery Network', 'Database', 'Data Pipeline', 'Desktop', 'Developer Tool', 'Domain Name Service', 'ECS Workload', 'Embedded', 'Energy', 'Fargate', 'File', 'File Storage', 'Firewall', 'Function', 'Gaming', 'Gateway', 'Infrastructure as Code', 'IAM Policy', 'IP Phone', 'Image', 'Key-Value Store', 'Kubernetes Network', 'Kubernetes Secret', 'Kubernetes Storage', 'Kubernetes Workload', 'Laptop', 'Load Balancer', 'Machine Learning', 'Medical Device', 'Mobile', 'Monitoring and Logging', 'Namespace', 'Network Access Control', 'Network Device', 'Network Interface', 'Network Security Group', 'Network', 'Non-Relational Database - NoSQL', 'Notification Service', 'Object', 'Object Storage', 'Other Device', 'Other Server', 'Other Workstation', 'Payment System', 'Peering', 'Physical Server', 'Printer', 'Queuing Service', 'Relational Database - SQL', 'Repository', 'Resource Management', 'Role', 'Roles & Permissions', 'SaaS', 'Secret', 'Security', 'Security Management', 'Serverless Function', 'Server Infrastructure', 'Service Account', 'Smart Office', 'Smart Watch', 'Storage', 'UMPC', 'Users and Groups', 'Video', 'Virtual Disk', 'Virtual Machine', 'Virtual Network')]
        [string[]]$SubCategory,

        [Parameter(Mandatory = $false)]
        [Alias('imageId__contains')]
        [string[]]$ImageIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('osVersion__contains')]
        [string[]]$OsVersionContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not Reviewed', 'Under Analysis', 'Not Trusted', 'Allowed', '')]
        [string[]]$DeviceReview,

        [Parameter(Mandatory = $false)]
        [string[]]$AllTagsKey,

        [Parameter(Mandatory = $false)]
        [Alias('hostnames__contains')]
        [string[]]$HostnamesContains,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [Alias('k8sType__nin')]
        [string[]]$K8sTypeNin,

        [Parameter(Mandatory = $false)]
        [Alias('k8sServiceName__contains')]
        [string[]]$K8sServiceNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sAnnotationsUnifiedKeyValue__contains')]
        [string[]]$K8sAnnotationsUnifiedKeyValueContains,

        [Parameter(Mandatory = $false)]
        [Alias('scanStatus__contains')]
        [string[]]$ScanStatusContains,

        [Parameter(Mandatory = $false)]
        [string[]]$Architecture,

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
        [Alias('subnetId__contains')]
        [string[]]$SubnetIdContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Active', 'Inactive')]
        [string[]]$AssetStatus,

        [Parameter(Mandatory = $false)]
        [Alias('domain__nin')]
        [string[]]$DomainNin,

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
        [Alias('allTagsKey__exists')]
        [string[]]$AllTagsKeyExists,

        [Parameter(Mandatory = $false)]
        [string[]]$Domain,

        [Parameter(Mandatory = $false)]
        [Alias('osFamily__nin')]
        [string[]]$OsFamilyNin,

        [Parameter(Mandatory = $false)]
        [string[]]$ScanStatus,

        [Parameter(Mandatory = $false)]
        [string[]]$OsNameVersion,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/xdr/assets/surface/cloud/export"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'TagsKeyContains' = 'tagsKey__contains'; 'AssetCriticalityNin' = 'assetCriticality__nin'; 'InfectionStatusNin' = 'infectionStatus__nin'; 'StateNin' = 'state__nin'; 'CloudProviderAccountNameNin' = 'cloudProviderAccountName__nin'; 'K8sRunningOnNodesContains' = 'k8sRunningOnNodes__contains'; 'TagsKeyNin' = 'tagsKey__nin'; 'CloudResourceIdContains' = 'cloudResourceId__contains'; 'CloudProviderSubscriptionIdContains' = 'cloudProviderSubscriptionId__contains'; 'TagsKeyExists' = 'tagsKey__exists'; 'ScanStatusNin' = 'scanStatus__nin'; 'EncryptionTypeNin' = 'encryptionType__nin'; 'IpAddressContains' = 'ipAddress__contains'; 'TagsKeyValueContains' = 'tagsKeyValue__contains'; 'CloudTagsKeyNin' = 'cloudTagsKey__nin'; 'K8sPolicyTypeContains' = 'k8sPolicyType__contains'; 'TagsKeyNexists' = 'tagsKey__nexists'; 'RiskFactorsNin' = 'riskFactors__nin'; 'CloudProviderAccountIdContains' = 'cloudProviderAccountId__contains'; 'ImageNameContains' = 'imageName__contains'; 'SubnetsContains' = 'subnets__contains'; 'K8sServiceTypeContains' = 'k8sServiceType__contains'; 'InstanceRoleContains' = 'instanceRole__contains'; 'ThreatDetectionStatusNin' = 'threatDetectionStatus__nin'; 'ActiveCoverageNin' = 'activeCoverage__nin'; 'CloudProviderProjectIdContains' = 'cloudProviderProjectId__contains'; 'RegionNin' = 'region__nin'; 'AllTagsKeyValueNin' = 'allTagsKeyValue__nin'; 'AllTagsKeyNin' = 'allTagsKey__nin'; 'GatewayIpsContains' = 'gatewayIps__contains'; 'CloudTagsKeyValueNin' = 'cloudTagsKeyValue__nin'; 'ObjectCountNin' = 'objectCount__nin'; 'OsNameVersionNin' = 'osNameVersion__nin'; 'K8sResourceIdContains' = 'k8sResourceId__contains'; 'MissingCoverageNin' = 'missingCoverage__nin'; 'AssetStatusNin' = 'assetStatus__nin'; 'StateContains' = 'state__contains'; 'RegionContains' = 'region__contains'; 'DeviceReviewNin' = 'deviceReview__nin'; 'AssetContactEmailNin' = 'assetContactEmail__nin'; 'K8sNodeContains' = 'k8sNode__contains'; 'K8sNodeNin' = 'k8sNode__nin'; 'OsNameVersionContains' = 'osNameVersion__contains'; 'DomainContains' = 'domain__contains'; 'ResourceTypeNin' = 'resourceType__nin'; 'GatewayMacsContains' = 'gatewayMacs__contains'; 'OsNin' = 'os__nin'; 'K8sClusterNin' = 'k8sCluster__nin'; 'K8sNamespaceContains' = 'k8sNamespace__contains'; 'K8sLabelsUnifiedKeyContains' = 'k8sLabelsUnifiedKey__contains'; 'SurfacesNin' = 'surfaces__nin'; 'IdIn' = 'id__in'; 'CloudTagsKeyValueContains' = 'cloudTagsKeyValue__contains'; 'ResourceTypeContains' = 'resourceType__contains'; 'MemoryReadableNin' = 'memoryReadable__nin'; 'K8sLabelsUnifiedKeyValueContains' = 'k8sLabelsUnifiedKeyValue__contains'; 'K8sClusterContains' = 'k8sCluster__contains'; 'CloudProviderOrganizationUnitContains' = 'cloudProviderOrganizationUnit__contains'; 'CloudProviderOrganizationContains' = 'cloudProviderOrganization__contains'; 'K8sUpdateStrategyContains' = 'k8sUpdateStrategy__contains'; 'MacAddressesContains' = 'macAddresses__contains'; 'InstanceTypeContains' = 'instanceType__contains'; 'NameContains' = 'name__contains'; 'K8sAnnotationsUnifiedKeyContains' = 'k8sAnnotationsUnifiedKey__contains'; 'ThreatDetectionStatusContains' = 'threatDetectionStatus__contains'; 'CloudProviderAccountIdNin' = 'cloudProviderAccountId__nin'; 'AllTagsKeyNexists' = 'allTagsKey__nexists'; 'VirtualNetworkIdContains' = 'virtualNetworkId__contains'; 'InstanceIdContains' = 'instanceId__contains'; 'S1UpdatedAtBetween' = 's1UpdatedAt__between'; 'AssetEnvironmentNin' = 'assetEnvironment__nin'; 'K8sVersionNin' = 'k8sVersion__nin'; 'NamesNin' = 'names__nin'; 'K8sDeploymentStrategyContains' = 'k8sDeploymentStrategy__contains'; 'OsVersionNin' = 'osVersion__nin'; 'SubCategoryNin' = 'subCategory__nin'; 'CoreCountNin' = 'coreCount__nin'; 'NetworkSecurityGroupsContains' = 'networkSecurityGroups__contains'; 'ArchitectureNin' = 'architecture__nin'; 'ImageIdContains' = 'imageId__contains'; 'OsVersionContains' = 'osVersion__contains'; 'HostnamesContains' = 'hostnames__contains'; 'K8sTypeNin' = 'k8sType__nin'; 'K8sServiceNameContains' = 'k8sServiceName__contains'; 'K8sAnnotationsUnifiedKeyValueContains' = 'k8sAnnotationsUnifiedKeyValue__contains'; 'ScanStatusContains' = 'scanStatus__contains'; 'IdContains' = 'id__contains'; 'CloudProviderAccountNameContains' = 'cloudProviderAccountName__contains'; 'InternalIpsContains' = 'internalIps__contains'; 'SubnetIdContains' = 'subnetId__contains'; 'DomainNin' = 'domain__nin'; 'K8sClusterIdContains' = 'k8sClusterId__contains'; 'CloudTagsKeyContains' = 'cloudTagsKey__contains'; 'TagsKeyValueNin' = 'tagsKeyValue__nin'; 'AllTagsKeyExists' = 'allTagsKey__exists'; 'OsFamilyNin' = 'osFamily__nin' }
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

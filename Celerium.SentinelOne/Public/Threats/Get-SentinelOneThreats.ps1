function Get-SentinelOneThreats {
<#
    .SYNOPSIS
        Get Threats

    .DESCRIPTION
        The Get-SentinelOneThreats cmdlet invokes the GET method of the /web/api/v2.1/threats endpoint (Get Threats)

        Get data of threats that match the filter.
        Best Practice: Use the filters. Each threat gives a number of data lines that will quickly fill the page limit. When response caching is enabled, a nonempty X-Use-Cache header permits cached pagination totals: fresh for 30 seconds, up to 300 seconds old during refresh. Rows remain live; countOnly requests remain exact.

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'createdAt', 'updatedAt', 'mitigationStatus', 'fileDisplayName', 'agentVersion', 'agentMachineType', 'siteId', 'siteName', 'agentComputerName', 'filePath', 'contentHash', 'collectionId', 'classification', 'createdDate', 'cloudAccount', 'cloudImage', 'cloudInstanceId', 'cloudInstanceSize', 'cloudLocation', 'cloudNetwork'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER CreatedAtLt
        Created at lesser than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Created at greater than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Created at lesser or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Created at greater or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLt
        Updated at lesser than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGt
        Updated at greater than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        Updated at lesser or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        Updated at greater or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ContentHashes
        List of sha1 hashes to search for. Example: "d,d,d,5,0,3,0,a,3,d,0,2,9,f,3,8,4,5,f,c,1,0,5,2,4,1,9,8,2,9,f,0,8,f,3,1,2,2,4,0".

    .PARAMETER DisplayName
        Display name

    .PARAMETER MitigationStatuses
        Filter threats by a specific status. Example: "not_mitigated".

        Allowed values:
        'not_mitigated', 'mitigated', 'marked_as_benign'

    .PARAMETER MitigationStatusesNin
        Filter threats not by a specific status. Example: "not_mitigated".

        Allowed values:
        'not_mitigated', 'mitigated', 'marked_as_benign'

    .PARAMETER AgentIds
        List of Agent IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER Storylines
        List of Agent context to search for

    .PARAMETER Ids
        List of threat IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER CollectionIds
        List of collection IDs to search. Example: "225494730938493804,225494730938493915".

    .PARAMETER Engines
        Included engines. Example: "reputation".

        Allowed values:
        'reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents'

    .PARAMETER EnginesNin
        Excluded engines. Example: "reputation".

        Allowed values:
        'reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents'

    .PARAMETER DetectionEngines
        Included engines. Example: "reputation".

        Allowed values:
        'reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents'

    .PARAMETER DetectionEnginesNin
        Excluded engines. Example: "reputation".

        Allowed values:
        'reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents'

    .PARAMETER Classifications
        List of threat classifications to search

    .PARAMETER ClassificationsNin
        List of threat classifications not to search

    .PARAMETER ClassificationSources
        Classification sources list. Example: "Cloud".

        Allowed values:
        'Cloud', 'Behavioral', 'Static', 'Engine'

    .PARAMETER ClassificationSourcesNin
        Classification sources list to exclude. Example: "Cloud".

        Allowed values:
        'Cloud', 'Behavioral', 'Static', 'Engine'

    .PARAMETER AgentVersions
        Include Agent versions. Example: "2.5.1.1320".

    .PARAMETER AgentVersionsNin
        Excluded Agent versions. Example: "2.5.1.1320".

    .PARAMETER AgentMachineTypes
        Include Agent machine types. Example: "unknown".

        Allowed values:
        'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

    .PARAMETER AgentMachineTypesNin
        Excluded Agent machine types. Example: "unknown".

        Allowed values:
        'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

    .PARAMETER OsTypes
        Included OS types. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER OsTypesNin
        Excluded OS types. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER OsArchs
        Included OS Architectures. Example: "32 bit".

        Allowed values:
        '32 bit', '64 bit', 'ARM64'

    .PARAMETER OsNames
        Defines the osNames value

    .PARAMETER OsNamesNin
        Defines the osNamesNin value

    .PARAMETER AgentIsActive
        Include Agents currently connected to the Management Console

    .PARAMETER InitiatedBy
        Only include threats from specific initiating sources. Example: "agent_policy,dv_command".

        Allowed values:
        'agent_policy', 'full_disk_scan', 'sentinelctl', 'dv_command', 'console_api', 'on_demand_scan', 'star_active', 'star_manual', 'cloud_detection', 'threat_intelligence', 'watchtower_cloud_detection', 'informational_alert_mitigation'

    .PARAMETER InitiatedByNin
        Exclude threats with specific initiating sources. Example: "agent_policy,dv_command".

        Allowed values:
        'agent_policy', 'full_disk_scan', 'sentinelctl', 'dv_command', 'console_api', 'on_demand_scan', 'star_active', 'star_manual', 'cloud_detection', 'threat_intelligence', 'watchtower_cloud_detection', 'informational_alert_mitigation'

    .PARAMETER ConfidenceLevels
        Filter threats by a specific confidence level. Example: "malicious".

        Allowed values:
        'malicious', 'suspicious', 'n/a'

    .PARAMETER ConfidenceLevelsNin
        Exclude threats with specific confidence level. Example: "malicious".

        Allowed values:
        'malicious', 'suspicious', 'n/a'

    .PARAMETER AnalystVerdicts
        Filter threats by a specific analyst verdict. Example: "true_positive,suspicious".

        Allowed values:
        'undefined', 'true_positive', 'false_positive', 'suspicious'

    .PARAMETER AnalystVerdictsNin
        Exclude threats with specific analyst verdicts. Example: "true_positive,suspicious".

        Allowed values:
        'undefined', 'true_positive', 'false_positive', 'suspicious'

    .PARAMETER IncidentStatuses
        Filter threats by a specific incident status. Example: "unresolved,in_progress".

        Allowed values:
        'unresolved', 'in_progress', 'resolved'

    .PARAMETER IncidentStatusesNin
        Exclude threats with specific incident statuses. Example: "unresolved,in_progress".

        Allowed values:
        'unresolved', 'in_progress', 'resolved'

    .PARAMETER NoteExists
        The threat contains at least one note

    .PARAMETER FailedActions
        At least one action failed on the threat

    .PARAMETER RebootRequired
        A reboot is required on any endpoint for at least one action on the threat

    .PARAMETER PendingActions
        At least one action is pending for the Agent for the threat

    .PARAMETER ExternalTicketExists
        The threat contains ticket number

    .PARAMETER ExternalTicketIds
        External ticket ID for the threat

    .PARAMETER MitigatedPreemptively
        If the threat was detected pre-execution or post-execution

    .PARAMETER AgentTagsData
        Filter threats by assigned tags to the related agent. Given in form of a JSON where each key represents a tag key, and each value represents a list of string values to filter by. To filter by unassigned tag values, use __nin suffix in the tag key. Example: "{"key1": ["value1_1", "value1_2"], "key2__nin": ["value2"]}".

    .PARAMETER HasAgentTags
        Include only Threats whose Agent is assigned any tags if True, or none if False

    .PARAMETER Query
        Full text search for fields: threat_details, content_hash, computer_name, file_path, uuid, detection_agent_version, realtime_agent_version, detection_agent_domain, command_line_arguments, initiated_by_username, storyline, originated_process, k8s_cluster_name, k8s_node_name, k8s_node_labels, k8s_namespace_name, k8s_namespace_labels, k8s_controller_name, k8s_controller_labels, k8s_pod_name, k8s_pod_labels, container_name, container_image_name, container_labels, external_ticket_id

    .PARAMETER ContentHashContains
        Free-text filter by file content hash (supports multiple values). Example: "5f09bcff3".

    .PARAMETER ThreatDetailsContains
        Free-text filter by threat details(supports multiple values). Example: "malware.exe,virus.exe".

    .PARAMETER FilePathContains
        Free-text filter by file path (supports multiple values). Example: "\MyUser\Downloads".

    .PARAMETER ComputerNameContains
        Free-text filter by computer name (supports multiple values). Example: "john-office,WIN".

    .PARAMETER UuidContains
        Free-text filter by Agent UUID (supports multiple values). Example: "e92-01928,b055".

    .PARAMETER DetectionAgentVersionContains
        Free-text filter by Agent version at detection time (supports multiple values). Example: "1.1.1.1,2.2.".

    .PARAMETER RealtimeAgentVersionContains
        Free-text filter by Agent version at current time (supports multiple values). Example: "1.1.1.1,2.2.".

    .PARAMETER DetectionAgentDomainContains
        Free-text filter by Agent domain at detection time (supports multiple values). Example: "sentinel,sentinelone.com".

    .PARAMETER CommandLineArgumentsContains
        Free-text filter by threat command line arguments (supports multiple values). Example: "/usr/sbin/,wget".

    .PARAMETER InitiatedByUsernameContains
        Free-text filter by the username that initiated that threat (supports multiple values). Example: "John,John Doe".

    .PARAMETER StorylineContains
        Free-text filter by threat storyline (supports multiple values). Example: "0000C2E97648,0006FC73-77B4-470F-AAC7-".

    .PARAMETER OriginatedProcessContains
        Free-text filter by the originated process name of the threat (supports multiple values)

    .PARAMETER PublisherNameContains
        Free-text filter by threat's publisher name (supports multiple values). Example: "GOOGLE,Apple Inc.".

    .PARAMETER SignerIdentityContains
        Free-text filter by threat's signer identity (certificate ID) (supports multiple values). Example: "3BDA323E552DB1FDC0A9DD871E8CADDA2FCBB419".

    .PARAMETER K8sClusterNameContains
        Free-text filter by the endpoint Kubernetes cluster name (supports multiple values)

    .PARAMETER K8sNodeNameContains
        Free-text filter by the endpoint Kubernetes node name (supports multiple values)

    .PARAMETER K8sNodeLabelsContains
        Free-text filter by the endpoint Kubernetes node labels (supports multiple values)

    .PARAMETER K8sNamespaceNameContains
        Free-text filter by the endpoint Kubernetes namespace name (supports multiple values)

    .PARAMETER K8sNamespaceLabelsContains
        Free-text filter by the endpoint Kubernetes namespace labels (supports multiple values)

    .PARAMETER K8sControllerNameContains
        Free-text filter by the endpoint Kubernetes controller name (supports multiple values)

    .PARAMETER K8sControllerLabelsContains
        Free-text filter by the endpoint Kubernetes controller labels (supports multiple values)

    .PARAMETER K8sPodNameContains
        Free-text filter by the endpoint Kubernetes pod name (supports multiple values)

    .PARAMETER K8sPodLabelsContains
        Free-text filter by the endpoint Kubernetes pod labels (supports multiple values)

    .PARAMETER ContainerNameContains
        Free-text filter by the endpoint container name (supports multiple values)

    .PARAMETER ContainerImageNameContains
        Free-text filter by the endpoint container image name (supports multiple values)

    .PARAMETER ContainerLabelsContains
        Free-text filter by the endpoint container labels (supports multiple values)

    .PARAMETER ExternalTicketIdContains
        Free-text filter by the threat external ticket ID (supports multiple values)

    .PARAMETER CountsFor
        comma-separated list of fields to be shown. Example: "osTypes,machineTypes".

    .PARAMETER Resolved
        This is used for backward-compatibility with API 2.0.

    .PARAMETER CloudProvider
        Agents from which cloud provider

    .PARAMETER CloudProviderNin
        Exclude Agents from these cloud provider

    .PARAMETER AwsSecurityGroupsContains
        Free-text filter by aws securityGroups(supports multiple values)

    .PARAMETER CloudAccountContains
        Free-text filter by cloud account (supports multiple values)

    .PARAMETER CloudImageContains
        Free-text filter by cloud image (supports multiple values)

    .PARAMETER CloudInstanceIdContains
        Free-text filter by cloud instance id(supports multiple values)

    .PARAMETER CloudInstanceSizeContains
        Free-text filter by cloud instance size(supports multiple values)

    .PARAMETER CloudLocationContains
        Free-text filter by cloud location (supports multiple values)

    .PARAMETER CloudNetworkContains
        Free-text filter by cloud network (supports multiple values)

    .PARAMETER AwsRoleContains
        Free-text filter by aws role(supports multiple values)

    .PARAMETER AwsSubnetIdsContains
        Free-text filter by aws subnet ids (supports multiple values)

    .PARAMETER AzureResourceGroupContains
        Free-text filter by azure resource group(supports multiple values)

    .PARAMETER GcpServiceAccountContains
        Free-text filter by gcp service account (supports multiple values)

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneThreats

        Returns the result of the /web/api/v2.1/threats endpoint

    .EXAMPLE
        Get-SentinelOneThreats -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/threats endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneThreats -AllResults

        Returns every item from the /web/api/v2.1/threats endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/threats
        Required permissions : Threats.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreats.html
#>

    [CmdletBinding()]
    [Alias('Get-S1Threats')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'createdAt', 'updatedAt', 'mitigationStatus', 'fileDisplayName', 'agentVersion', 'agentMachineType', 'siteId', 'siteName', 'agentComputerName', 'filePath', 'contentHash', 'collectionId', 'classification', 'createdDate', 'cloudAccount', 'cloudImage', 'cloudInstanceId', 'cloudInstanceSize', 'cloudLocation', 'cloudNetwork')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lt')]
        [string]$UpdatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gt')]
        [string]$UpdatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lte')]
        [string]$UpdatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gte')]
        [string]$UpdatedAtGte,

        [Parameter(Mandatory = $false)]
        [string[]]$ContentHashes,

        [Parameter(Mandatory = $false)]
        [string]$DisplayName,

        [Parameter(Mandatory = $false)]
        [ValidateSet('not_mitigated', 'mitigated', 'marked_as_benign')]
        [string[]]$MitigationStatuses,

        [Parameter(Mandatory = $false)]
        [ValidateSet('not_mitigated', 'mitigated', 'marked_as_benign')]
        [string[]]$MitigationStatusesNin,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Storylines,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$CollectionIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents')]
        [string[]]$Engines,

        [Parameter(Mandatory = $false)]
        [ValidateSet('reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents')]
        [string[]]$EnginesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents')]
        [string[]]$DetectionEngines,

        [Parameter(Mandatory = $false)]
        [ValidateSet('reputation', 'sentinelone_cloud', 'cloud_detection', 'user_blacklist', 'pre_execution', 'pre_execution_suspicious', 'executables', 'data_files', 'exploits', 'penetration', 'pup', 'lateral_movement', 'remote_shell', 'manual', 'application_control', 'threat_intelligence', 'watchtower_cloud_detection', 'driver_blocking', 'idr', 'drift_detection', 'network_protection', 'application_detection', 'ai_agents')]
        [string[]]$DetectionEnginesNin,

        [Parameter(Mandatory = $false)]
        [string[]]$Classifications,

        [Parameter(Mandatory = $false)]
        [string[]]$ClassificationsNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Cloud', 'Behavioral', 'Static', 'Engine')]
        [string[]]$ClassificationSources,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Cloud', 'Behavioral', 'Static', 'Engine')]
        [string[]]$ClassificationSourcesNin,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentVersions,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentVersionsNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper')]
        [string[]]$AgentMachineTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper')]
        [string[]]$AgentMachineTypesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('32 bit', '64 bit', 'ARM64')]
        [string[]]$OsArchs,

        [Parameter(Mandatory = $false)]
        [string[]]$OsNames,

        [Parameter(Mandatory = $false)]
        [string[]]$OsNamesNin,

        [Parameter(Mandatory = $false)]
        [bool]$AgentIsActive,

        [Parameter(Mandatory = $false)]
        [ValidateSet('agent_policy', 'full_disk_scan', 'sentinelctl', 'dv_command', 'console_api', 'on_demand_scan', 'star_active', 'star_manual', 'cloud_detection', 'threat_intelligence', 'watchtower_cloud_detection', 'informational_alert_mitigation')]
        [string[]]$InitiatedBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('agent_policy', 'full_disk_scan', 'sentinelctl', 'dv_command', 'console_api', 'on_demand_scan', 'star_active', 'star_manual', 'cloud_detection', 'threat_intelligence', 'watchtower_cloud_detection', 'informational_alert_mitigation')]
        [string[]]$InitiatedByNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('malicious', 'suspicious', 'n/a')]
        [string[]]$ConfidenceLevels,

        [Parameter(Mandatory = $false)]
        [ValidateSet('malicious', 'suspicious', 'n/a')]
        [string[]]$ConfidenceLevelsNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('undefined', 'true_positive', 'false_positive', 'suspicious')]
        [string[]]$AnalystVerdicts,

        [Parameter(Mandatory = $false)]
        [ValidateSet('undefined', 'true_positive', 'false_positive', 'suspicious')]
        [string[]]$AnalystVerdictsNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('unresolved', 'in_progress', 'resolved')]
        [string[]]$IncidentStatuses,

        [Parameter(Mandatory = $false)]
        [ValidateSet('unresolved', 'in_progress', 'resolved')]
        [string[]]$IncidentStatusesNin,

        [Parameter(Mandatory = $false)]
        [bool]$NoteExists,

        [Parameter(Mandatory = $false)]
        [bool]$FailedActions,

        [Parameter(Mandatory = $false)]
        [bool]$RebootRequired,

        [Parameter(Mandatory = $false)]
        [bool]$PendingActions,

        [Parameter(Mandatory = $false)]
        [bool]$ExternalTicketExists,

        [Parameter(Mandatory = $false)]
        [string[]]$ExternalTicketIds,

        [Parameter(Mandatory = $false)]
        [bool]$MitigatedPreemptively,

        [Parameter(Mandatory = $false)]
        [string]$AgentTagsData,

        [Parameter(Mandatory = $false)]
        [bool]$HasAgentTags,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [Alias('contentHash__contains')]
        [string[]]$ContentHashContains,

        [Parameter(Mandatory = $false)]
        [Alias('threatDetails__contains')]
        [string[]]$ThreatDetailsContains,

        [Parameter(Mandatory = $false)]
        [Alias('filePath__contains')]
        [string[]]$FilePathContains,

        [Parameter(Mandatory = $false)]
        [Alias('computerName__contains')]
        [string[]]$ComputerNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('uuid__contains')]
        [string[]]$UuidContains,

        [Parameter(Mandatory = $false)]
        [Alias('detectionAgentVersion__contains')]
        [string[]]$DetectionAgentVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('realtimeAgentVersion__contains')]
        [string[]]$RealtimeAgentVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('detectionAgentDomain__contains')]
        [string[]]$DetectionAgentDomainContains,

        [Parameter(Mandatory = $false)]
        [Alias('commandLineArguments__contains')]
        [string[]]$CommandLineArgumentsContains,

        [Parameter(Mandatory = $false)]
        [Alias('initiatedByUsername__contains')]
        [string[]]$InitiatedByUsernameContains,

        [Parameter(Mandatory = $false)]
        [Alias('storyline__contains')]
        [string[]]$StorylineContains,

        [Parameter(Mandatory = $false)]
        [Alias('originatedProcess__contains')]
        [string[]]$OriginatedProcessContains,

        [Parameter(Mandatory = $false)]
        [Alias('publisherName__contains')]
        [string[]]$PublisherNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('signerIdentity__contains')]
        [string[]]$SignerIdentityContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sClusterName__contains')]
        [string[]]$K8sClusterNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNodeName__contains')]
        [string[]]$K8sNodeNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNodeLabels__contains')]
        [string[]]$K8sNodeLabelsContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNamespaceName__contains')]
        [string[]]$K8sNamespaceNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNamespaceLabels__contains')]
        [string[]]$K8sNamespaceLabelsContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sControllerName__contains')]
        [string[]]$K8sControllerNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sControllerLabels__contains')]
        [string[]]$K8sControllerLabelsContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sPodName__contains')]
        [string[]]$K8sPodNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sPodLabels__contains')]
        [string[]]$K8sPodLabelsContains,

        [Parameter(Mandatory = $false)]
        [Alias('containerName__contains')]
        [string[]]$ContainerNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('containerImageName__contains')]
        [string[]]$ContainerImageNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('containerLabels__contains')]
        [string[]]$ContainerLabelsContains,

        [Parameter(Mandatory = $false)]
        [Alias('externalTicketId__contains')]
        [string[]]$ExternalTicketIdContains,

        [Parameter(Mandatory = $false)]
        [string]$CountsFor,

        [Parameter(Mandatory = $false)]
        [bool]$Resolved,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudProvider,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudProviderNin,

        [Parameter(Mandatory = $false)]
        [Alias('awsSecurityGroups__contains')]
        [string[]]$AwsSecurityGroupsContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudAccount__contains')]
        [string[]]$CloudAccountContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudImage__contains')]
        [string[]]$CloudImageContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudInstanceId__contains')]
        [string[]]$CloudInstanceIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudInstanceSize__contains')]
        [string[]]$CloudInstanceSizeContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudLocation__contains')]
        [string[]]$CloudLocationContains,

        [Parameter(Mandatory = $false)]
        [Alias('cloudNetwork__contains')]
        [string[]]$CloudNetworkContains,

        [Parameter(Mandatory = $false)]
        [Alias('awsRole__contains')]
        [string[]]$AwsRoleContains,

        [Parameter(Mandatory = $false)]
        [Alias('awsSubnetIds__contains')]
        [string[]]$AwsSubnetIdsContains,

        [Parameter(Mandatory = $false)]
        [Alias('azureResourceGroup__contains')]
        [string[]]$AzureResourceGroupContains,

        [Parameter(Mandatory = $false)]
        [Alias('gcpServiceAccount__contains')]
        [string[]]$GcpServiceAccountContains,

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

        $ResourceUri = "/web/api/v2.1/threats"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGte' = 'createdAt__gte'; 'UpdatedAtLt' = 'updatedAt__lt'; 'UpdatedAtGt' = 'updatedAt__gt'; 'UpdatedAtLte' = 'updatedAt__lte'; 'UpdatedAtGte' = 'updatedAt__gte'; 'ContentHashContains' = 'contentHash__contains'; 'ThreatDetailsContains' = 'threatDetails__contains'; 'FilePathContains' = 'filePath__contains'; 'ComputerNameContains' = 'computerName__contains'; 'UuidContains' = 'uuid__contains'; 'DetectionAgentVersionContains' = 'detectionAgentVersion__contains'; 'RealtimeAgentVersionContains' = 'realtimeAgentVersion__contains'; 'DetectionAgentDomainContains' = 'detectionAgentDomain__contains'; 'CommandLineArgumentsContains' = 'commandLineArguments__contains'; 'InitiatedByUsernameContains' = 'initiatedByUsername__contains'; 'StorylineContains' = 'storyline__contains'; 'OriginatedProcessContains' = 'originatedProcess__contains'; 'PublisherNameContains' = 'publisherName__contains'; 'SignerIdentityContains' = 'signerIdentity__contains'; 'K8sClusterNameContains' = 'k8sClusterName__contains'; 'K8sNodeNameContains' = 'k8sNodeName__contains'; 'K8sNodeLabelsContains' = 'k8sNodeLabels__contains'; 'K8sNamespaceNameContains' = 'k8sNamespaceName__contains'; 'K8sNamespaceLabelsContains' = 'k8sNamespaceLabels__contains'; 'K8sControllerNameContains' = 'k8sControllerName__contains'; 'K8sControllerLabelsContains' = 'k8sControllerLabels__contains'; 'K8sPodNameContains' = 'k8sPodName__contains'; 'K8sPodLabelsContains' = 'k8sPodLabels__contains'; 'ContainerNameContains' = 'containerName__contains'; 'ContainerImageNameContains' = 'containerImageName__contains'; 'ContainerLabelsContains' = 'containerLabels__contains'; 'ExternalTicketIdContains' = 'externalTicketId__contains'; 'AwsSecurityGroupsContains' = 'awsSecurityGroups__contains'; 'CloudAccountContains' = 'cloudAccount__contains'; 'CloudImageContains' = 'cloudImage__contains'; 'CloudInstanceIdContains' = 'cloudInstanceId__contains'; 'CloudInstanceSizeContains' = 'cloudInstanceSize__contains'; 'CloudLocationContains' = 'cloudLocation__contains'; 'CloudNetworkContains' = 'cloudNetwork__contains'; 'AwsRoleContains' = 'awsRole__contains'; 'AwsSubnetIdsContains' = 'awsSubnetIds__contains'; 'AzureResourceGroupContains' = 'azureResourceGroup__contains'; 'GcpServiceAccountContains' = 'gcpServiceAccount__contains' }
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

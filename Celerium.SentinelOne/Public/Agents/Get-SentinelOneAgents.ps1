function Get-SentinelOneAgents {
<#
    .SYNOPSIS
        Get Agents

    .DESCRIPTION
        The Get-SentinelOneAgents cmdlet invokes the GET method of the /web/api/v2.1/agents endpoint (Get Agents)

        Get the Agents, and their data, that match the filter. This command gives the Agent ID, which you can use in other commands.
        To save the list and data to a CSV file, use "export/agents".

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

        Allowed values: 90 values are accepted, use tab completion to view them

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER FilteredGroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER FilteredSiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER RegisteredAtBetween
        Date range for first registration time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978764288-1514978999999".

    .PARAMETER LastActiveDateBetween
        Date range for last active date(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978764288-1514978999999".

    .PARAMETER LastSuccessfulScanDateBetween
        Date range for last successful full disk scan(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978764288-1514978999999".

    .PARAMETER IsActive
        Include only active Agents

    .PARAMETER IsPendingUninstall
        Include only Agents with pending uninstall requests

    .PARAMETER Infected
        Include only Agents with at least one active threat

    .PARAMETER IsUpToDate
        Include only Agents with updated software

    .PARAMETER Query
        A free-text search term, will match applicable attributes (sub-string match). Note: Device's physical addresses will be matched if they start with the search term only (no match if they contain the term). Example: "Linux".

    .PARAMETER AgentVersions
        Agent versions to include. Example: "2.0.0.0,2.1.5.144".

    .PARAMETER AgentVersionsNin
        Agent versions not to include. Example: "2.0.0.0,2.1.5.144".

    .PARAMETER RangerVersions
        Network Scanner versions to include. Example: "2.0.0.0,2.1.5.144".

    .PARAMETER RangerVersionsNin
        Network Scanner versions not to include. Example: "2.0.0.0,2.1.5.144".

    .PARAMETER OsArch
        OS architecture. Example: "32 bit".

        Allowed values:
        '32 bit', '64 bit', 'ARM64'

    .PARAMETER OsArches
        OS architectures to include. Example: "32 bit,64 bit".

        Allowed values:
        '32 bit', '64 bit', 'ARM64'

    .PARAMETER OsArchesNin
        OS architectures not to include. Example: "32 bit,64 bit".

        Allowed values:
        '32 bit', '64 bit', 'ARM64'

    .PARAMETER OsTypes
        Included OS types. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER OsTypesNin
        Not included OS types. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER ScanStatuses
        Included scan statuses. Example: "started,aborted".

        Allowed values:
        'none', 'started', 'aborted', 'finished'

    .PARAMETER ScanStatusesNin
        Not included scan statuses. Example: "started,aborted".

        Allowed values:
        'none', 'started', 'aborted', 'finished'

    .PARAMETER MachineTypes
        Included machine types. Example: "laptop,desktop".

        Allowed values:
        'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

    .PARAMETER MachineTypesNin
        Not included machine types. Example: "laptop,desktop".

        Allowed values:
        'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

    .PARAMETER StorageTypes
        Included storage types. Example: "NetApp,Dell,S3".

    .PARAMETER StorageTypesNin
        Excluded storage types. Example: "NetApp,Dell,S3".

    .PARAMETER NetworkStatuses
        Included network statuses. Example: "connected,connecting".

        Allowed values:
        'connected', 'disconnected', 'connecting', 'disconnecting'

    .PARAMETER NetworkStatusesNin
        Included network statuses. Example: "connected,connecting".

        Allowed values:
        'connected', 'disconnected', 'connecting', 'disconnecting'

    .PARAMETER Domains
        Included network domains. Example: "mybusiness.net,workgroup".

    .PARAMETER DomainsNin
        Not included network domains. Example: "mybusiness.net,workgroup".

    .PARAMETER EncryptedApplications
        Disk encryption status

    .PARAMETER TotalMemoryBetween
        Total memory range (GB, inclusive). Example: "4-8".

    .PARAMETER CoreCountBetween
        Possible number of CPU cores (inclusive). Example: "2-8".

    .PARAMETER CpuCountBetween
        Possible number of CPU cores (inclusive). Example: "2-8".

    .PARAMETER UserActionsNeeded
        Included pending user actions. Example: "reboot_needed,upgrade_needed".

        Allowed values:
        'none', 'user_action_needed', 'reboot_needed', 'upgrade_needed', 'incompatible_os', 'unprotected', 'rebootless_without_dynamic_detection', 'extended_exclusions_partially_accepted', 'reboot_required', 'pending_deprecation', 'ne_not_running', 'ne_cf_not_active', 'pending_performance_insights', 'prompt_security_certificate_missing', 'prompt_security_certificate_expired', 'reboot_category', 'missing_permissions_category', 'agent_suppressed_category', 'incompatible_os_category', 'unprotected_category', 'partial_functionality', 'performance_insights'

    .PARAMETER MissingPermissions
        Included missing permissions. Example: "user_action_needed_bluetooth_per,user_action_needed_fda_helper".

        Allowed values:
        'user_action_needed_fda', 'user_action_needed_rs_fda', 'user_action_needed_fda_helper', 'user_action_needed_fda_sentineld', 'user_action_needed_bluetooth_per', 'user_action_needed_network', 'user_action_needed_notifications'

    .PARAMETER UserActionsNeededNin
        Excluded pending user actions. Example: "reboot_needed,upgrade_needed".

        Allowed values:
        'none', 'user_action_needed', 'reboot_needed', 'upgrade_needed', 'incompatible_os', 'unprotected', 'rebootless_without_dynamic_detection', 'extended_exclusions_partially_accepted', 'reboot_required', 'pending_deprecation', 'ne_not_running', 'ne_cf_not_active', 'pending_performance_insights', 'prompt_security_certificate_missing', 'prompt_security_certificate_expired', 'reboot_category', 'missing_permissions_category', 'agent_suppressed_category', 'incompatible_os_category', 'unprotected_category', 'partial_functionality', 'performance_insights'

    .PARAMETER MissingPermissionsNin
        Excluded missing permissions. Example: "user_action_needed_bluetooth_per,user_action_needed_fda_helper".

        Allowed values:
        'user_action_needed_fda', 'user_action_needed_rs_fda', 'user_action_needed_fda_helper', 'user_action_needed_fda_sentineld', 'user_action_needed_bluetooth_per', 'user_action_needed_network', 'user_action_needed_notifications'

    .PARAMETER AdQuery
        An Active Directory query string. Example: "CN=Managers,DC=sentinelone,DC=com".

    .PARAMETER HasLocalConfiguration
        Agent has a local configuration set

    .PARAMETER ConsoleMigrationStatuses
        Migration status in. Example: "N/A".

        Allowed values:
        'N/A', 'Pending', 'Migrated', 'Failed'

    .PARAMETER ConsoleMigrationStatusesNin
        Migration status nin. Example: "N/A".

        Allowed values:
        'N/A', 'Pending', 'Migrated', 'Failed'

    .PARAMETER AgentOperatingModes
        Agent operating mode in. Example: "optimized".

        Allowed values:
        'optimized', 'standard'

    .PARAMETER AgentOperatingModesNin
        Agent operating mode nin. Example: "optimized".

        Allowed values:
        'optimized', 'standard'

    .PARAMETER AppsVulnerabilityStatuses
        Apps vulnerability status in. Example: "patch_required".

        Allowed values:
        'patch_required', 'up_to_date', 'not_applicable'

    .PARAMETER AppsVulnerabilityStatusesNin
        Apps vulnerability status nin. Example: "patch_required".

        Allowed values:
        'patch_required', 'up_to_date', 'not_applicable'

    .PARAMETER LocationIds
        Include only Agents reporting these locations. Example: "225494730938493804,225494730938493915".

    .PARAMETER LocationIdsNin
        Do not include only Agents reporting these locations. Example: "225494730938493804,225494730938493915".

    .PARAMETER InstallerTypes
        Include only Agents installed with these package types. Example: ".msi".

        Allowed values:
        '.msi', '.exe', '.deb', '.rpm', '.bsx', '.pkg', '.img', 'unknown', '.tar', '.zip', '.gz', '.xz'

    .PARAMETER InstallerTypesNin
        Exclude Agents installed with these package types. Example: ".msi".

        Allowed values:
        '.msi', '.exe', '.deb', '.rpm', '.bsx', '.pkg', '.img', 'unknown', '.tar', '.zip', '.gz', '.xz'

    .PARAMETER OperationalStates
        Agent operational state

    .PARAMETER OperationalStatesNin
        Do not include these Agent operational states

    .PARAMETER RemoteProfilingStates
        Agent remote profiling state

    .PARAMETER RemoteProfilingStatesNin
        Do not include these Agent remote profiling states

    .PARAMETER RangerStatuses
        Status of Network Discovery. Example: "NotApplicable".

        Allowed values:
        'NotApplicable', 'Enabled', 'Disabled'

    .PARAMETER RangerStatusesNin
        Do not include these Network Scanner Statuses. Example: "NotApplicable".

        Allowed values:
        'NotApplicable', 'Enabled', 'Disabled'

    .PARAMETER RangerStatus
        [DEPRECATED] Use rangerStatuses. Example: "NotApplicable".

        Allowed values:
        'NotApplicable', 'Enabled', 'Disabled'

    .PARAMETER ThreatRebootRequired
        Has at least one threat with at least one mitigation action pending reboot to succeed

    .PARAMETER NetworkQuarantineEnabled
        The agents supports Network Quarantine Control and its enabled for the agent's group

    .PARAMETER FirewallEnabled
        The agents supports Firewall Control and it is enabled for the agent's group

    .PARAMETER LocationEnabled
        The agents supports Location Awareness and it is enabled for the agent's group

    .PARAMETER CloudProvider
        Agents from which cloud provider

    .PARAMETER CloudProviderNin
        Exclude Agents from these cloud provider

    .PARAMETER TagsData
        Filter agents by their assigned tags. Given in form of a JSON where each key represents a tag key, and each value represents a list of string values to filter by. To filter by unassigned tag values, use __nin suffix in the tag key. Example: "{"key1": ["value1_1", "value1_2"], "key2__nin": ["value2"]}".

    .PARAMETER HasTags
        Include only Agents that have any tags assigned if True, or none if False

    .PARAMETER IsAdConnector
        The agents that are ADConnectors if True, or not if False

    .PARAMETER IsHyperAutomate
        The agents has Hyper Automate PNA enabled if True, or not if False

    .PARAMETER ActiveProtection
        Included agent active protections. Example: "edr,idr".

        Allowed values:
        'edr', 'idr'

    .PARAMETER ContainerizedWorkloadCounts
        Containerized workload counts

    .PARAMETER HasContainerizedWorkload
        Indicates whether the agent protects containerized workload at the moment

    .PARAMETER PacFileUsage
        Include only Agents using PAC file for proxy configuration. Accepts true, false, or none (for not reported).

    .PARAMETER ProxyMethod
        Filter by proxy method: Auto, System, User, Custom, None, Not Reported. Example: "Not Reported,None,Auto,System,User,Custom".

    .PARAMETER ProxyMethodNin
        Exclude by proxy method: Auto, System, User, Custom, None, Not Reported. Example: "Not Reported,None,Auto,System,User,Custom".

    .PARAMETER IsMgmtProxyEnabled
        Include only Agents using mgmt proxy. Accepts true, false, or none (for not reported).

    .PARAMETER IsEventSearchProxyEnabled
        Include only Agents using event search proxy. Accepts true, false, or none (for not reported).

    .PARAMETER ExternalIpContains
        Free-text filter by visible IP (supports multiple values). Example: "205,127.0".

    .PARAMETER ComputerNameContains
        Free-text filter by computer name (supports multiple values). Example: "john-office,WIN".

    .PARAMETER NetworkInterfaceInetContains
        Free-text filter by local IP (supports multiple values). Example: "192,10.0.0".

    .PARAMETER NetworkInterfacePhysicalContains
        Free-text filter by MAC address (supports multiple values). Example: "aa:0f,:41:".

    .PARAMETER NetworkInterfaceGatewayMacAddressContains
        Free-text filter by Gateway MAC address (supports multiple values). Example: "aa:0f,:41:".

    .PARAMETER LastLoggedInUserNameContains
        Free-text filter by username (supports multiple values). Example: "admin,johnd1".

    .PARAMETER OsVersionContains
        Free-text filter by OS full name and version (supports multiple values). Example: "Service Pack 1".

    .PARAMETER AdQueryContains
        Free-text filter by Active Directory string (supports multiple values). Example: "DC=sentinelone".

    .PARAMETER AdUserNameContains
        Free-text filter by Active Directory username string (supports multiple values). Example: "DC=sentinelone".

    .PARAMETER AdUserMemberContains
        Free-text filter by Active Directory user groups string (supports multiple values). Example: "DC=sentinelone".

    .PARAMETER AdUserQueryContains
        Free-text filter by Active Directory computer name or its groups (supports multiple values). Example: "DC=sentinelone,John".

    .PARAMETER AdComputerNameContains
        Free-text filter by Active Directory computer name string (supports multiple values). Example: "DC=sentinelone".

    .PARAMETER AdComputerMemberContains
        Free-text filter by Active Directory computer groups string (supports multiple values). Example: "DC=sentinelone".

    .PARAMETER AdComputerQueryContains
        Free-text filter by Active Directory computer name or its groups (supports multiple values). Example: "DC=sentinelone,Windows".

    .PARAMETER UuidContains
        Free-text filter by Agent UUID (supports multiple values). Example: "e92-01928,b055".

    .PARAMETER ExternalIdContains
        Free-text filter by external ID (Customer ID). Example: "Tag#1 - monitoring,Performance machine".

    .PARAMETER AwsRoleContains
        Free-text filter by aws role(supports multiple values)

    .PARAMETER AwsSecurityGroupsContains
        Free-text filter by aws securityGroups(supports multiple values)

    .PARAMETER AwsSubnetIdsContains
        Free-text filter by aws subnet ids (supports multiple values)

    .PARAMETER AgentNamespaceContains
        Free-text filter by agent namespace (supports multiple values)

    .PARAMETER AgentPodNameContains
        Free-text filter by agent pod name (supports multiple values)

    .PARAMETER AzureResourceGroupContains
        Free-text filter by azure resource group(supports multiple values)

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

    .PARAMETER CloudTagsContains
        Free-text filter by cloud tags (supports multiple values)

    .PARAMETER ClusterNameContains
        Free-text filter by cluster name (supports multiple values)

    .PARAMETER GcpServiceAccountContains
        Free-text filter by gcp service account (supports multiple values)

    .PARAMETER K8sNodeLabelsContains
        Free-text filter by K8s node labels (supports multiple values)

    .PARAMETER K8sNodeNameContains
        Free-text filter by K8s node name (supports multiple values)

    .PARAMETER K8sTypeContains
        Free-text filter by K8s type(supports multiple values)

    .PARAMETER K8sVersionContains
        Free-text filter by K8s version (supports multiple values)

    .PARAMETER LiveUpdateIdContains
        Free-text filter by live update ID (supports multiple values)

    .PARAMETER SerialNumberContains
        Free-text filter by Serial Number (supports multiple values)

    .PARAMETER EntraIdContains
        Free-text filter by Entra ID (supports multiple values)

    .PARAMETER AgentOperatingModeContains
        Free-text filter by Agent Operating Mode (supports multiple values)

    .PARAMETER CpuIdContains
        Free-text filter by CPU name (supports multiple values). Example: "Intel,AMD".

    .PARAMETER EcsTypeContains
        Free-text filter by ECS type

    .PARAMETER EcsVersionContains
        Free-text filter by ECS version

    .PARAMETER EcsClusterNameContains
        Free-text filter by ECS cluster name

    .PARAMETER EcsTaskArnContains
        Free-text filter by ECS task arn

    .PARAMETER EcsTaskAvailabilityZoneContains
        Free-text filter by ECS task availability zone

    .PARAMETER EcsServiceNameContains
        Free-text filter by ECS service name

    .PARAMETER EcsServiceArnContains
        Free-text filter by ECS service arn

    .PARAMETER EcsTaskDefinitionFamilyContains
        Free-text filter by ECS task definition family

    .PARAMETER EcsTaskDefinitionRevisionContains
        Free-text filter by ECS task definition revision

    .PARAMETER EcsTaskDefinitionArnContains
        Free-text filter by ECS task definition arn

    .PARAMETER IsDecommissioned
        Include active, decommissioned or both. Example: "True,False".

    .PARAMETER IsUninstalled
        Include installed, uninstalled or both. Example: "True,False".

    .PARAMETER ComputerNameOrUuidContains
        Free-text filter by computer name or uuid (supports multiple values)

    .PARAMETER Ids
        Included Agent IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER IdsNin
        Excluded Agent IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER FilterId
        Include all Agents matching this saved filter. Example: "225494730938493804".

    .PARAMETER DecommissionedAtGte
        Agents decommissioned after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DecommissionedAtLt
        Agents decommissioned before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DecommissionedAtLte
        Agents decommissioned before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DecommissionedAtGt
        Agents decommissioned after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DecommissionedAtBetween
        Date range for decommission time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER CreatedAtLt
        Agents created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Agents created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Agents created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Agents created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Date range for creation time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER UpdatedAtLt
        Agents updated before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        Agents updated before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGt
        Agents updated after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        Agents updated after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtBetween
        Date range for update time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER ComputerNameLike
        Match computer name partially (substring). Example: "Lab1".

    .PARAMETER ComputerName
        Computer name. Example: "My Office Desktop".

    .PARAMETER AgentVersionLt
        Agents versions less than given version. Example: "2.5.1.1320".

    .PARAMETER AgentVersionLte
        Agents versions less than or equal to given version. Example: "2.5.1.1320".

    .PARAMETER AgentVersionGt
        Agents versions greater than given version. Example: "2.5.1.1320".

    .PARAMETER AgentVersionGte
        Agents versions greater than or equal to given version. Example: "2.5.1.1320".

    .PARAMETER AgentVersionBetween
        Version range for agent version (format: <from_version>-<to_version>, inclusive). Example: "2.0.0.0-2.1.5.144".

    .PARAMETER Uuid
        Agent's universally unique identifier. Example: "ff819e70af13be381993075eb0ce5f2f6de05be2".

    .PARAMETER Uuids
        A list of included UUIDs. Example: "ff819e70af13be381993075eb0ce5f2f6de05b11,ff819e70af13be381993075eb0ce5f2f6de05c22".

    .PARAMETER ScanStatus
        Scan status. Example: "none".

        Allowed values:
        'none', 'started', 'aborted', 'finished'

    .PARAMETER ThreatMitigationStatus
        Include only Agents that have threats with this mitigation status. Example: "mitigated".

        Allowed values:
        'mitigated', 'blocked', 'active', 'suspicious', 'pending', 'suspicious_resolved'

    .PARAMETER ThreatResolved
        Include only Agents with at least one resolved threat

    .PARAMETER ThreatHidden
        Include only Agents with at least one hidden threat

    .PARAMETER ThreatContentHash
        Include only Agents that have at least one threat with this content hash. Example: "cf23df2207d99a74fbe169e3eba035e633b65d94".

    .PARAMETER ThreatCreatedAtLt
        Agents with threats reported before this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ThreatCreatedAtLte
        Agents with threats reported before or at this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ThreatCreatedAtGt
        Agents with threats reported after this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ThreatCreatedAtGte
        Agents with threats reported after or at this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ThreatCreatedAtBetween
        Agents with threats reported in a date range (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978764288-1514978999999".

    .PARAMETER ActiveThreats
        Include Agents with this amount of active threats. Example: "3".

    .PARAMETER ActiveThreatsGt
        Include Agents with at least this amount of active threats. Example: "5".

    .PARAMETER MitigationMode
        Agent mitigation mode policy. Example: "detect".

        Allowed values:
        'detect', 'protect'

    .PARAMETER MitigationModeSuspicious
        Mitigation mode policy for suspicious activity. Example: "detect".

        Allowed values:
        'detect', 'protect'

    .PARAMETER RegisteredAtLt
        Agents registered before this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER RegisteredAtLte
        Agents registered before or at this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER RegisteredAtGt
        Agents registered after this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER RegisteredAtGte
        Agents registered after or at this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastActiveDateLt
        Agents last active before this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastActiveDateLte
        Agents last active before or at this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastActiveDateGt
        Agents last active after this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastActiveDateGte
        Agents last active after or at this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastSuccessfulScanDateLt
        Agents last successful full disk scan before this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastSuccessfulScanDateLte
        Agents last successful full disk scan before or at this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastSuccessfulScanDateGt
        Agents last successful full disk scan after this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastSuccessfulScanDateGte
        Agents last successful full disk scan after or at this time. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CoreCountLt
        CPU cores (less than)

    .PARAMETER CoreCountLte
        CPU cores (less than or equal)

    .PARAMETER CoreCountGt
        CPU cores (more than)

    .PARAMETER CoreCountGte
        CPU cores (more than or equal)

    .PARAMETER CpuCountLt
        Number of CPUs (less than)

    .PARAMETER CpuCountLte
        Number of CPUs (less than or equal)

    .PARAMETER CpuCountGt
        Number of CPUs (more than)

    .PARAMETER CpuCountGte
        Number of CPUs (more than or equal)

    .PARAMETER TotalMemoryLt
        Memory size (MB, less than)

    .PARAMETER TotalMemoryLte
        Memory size (MB, less than or equal)

    .PARAMETER TotalMemoryGt
        Memory size (MB, more than)

    .PARAMETER TotalMemoryGte
        Memory size (MB, more than or equal)

    .PARAMETER MigrationStatus
        Migration status. Example: "N/A".

        Allowed values:
        'N/A', 'Pending', 'Migrated', 'Failed'

    .PARAMETER GatewayIp
        Gateway ip. Example: "192.168.0.1".

    .PARAMETER CsvFilterId
        The ID of the CSV file to filter by. Example: "225494730938493804".

    .PARAMETER RsoLevel
        Supported Remote Script Orchestration level. Example: "none".

        Allowed values:
        'none', 'pro', 'ars'

    .PARAMETER RemoteOpsForensicsSupported
        Include only agents that has Remote Ops Forensicsfeature supported

    .PARAMETER WindowsOsRevisionGte
        Agents os revision than or equal to given version

    .PARAMETER WindowsOsRevisionLte
        Agents os revision lower than or equal to given version

    .PARAMETER RsoLevels
        A list of included rso_levels. Example: "pro,ars".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAgents

        Returns the result of the /web/api/v2.1/agents endpoint

    .EXAMPLE
        Get-SentinelOneAgents -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/agents endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneAgents -AllResults

        Returns every item from the /web/api/v2.1/agents endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/agents
        Required permissions : Endpoints.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgents.html
#>

    [CmdletBinding()]
    [Alias('Get-S1Agents')]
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
        [ValidateSet('createdAt', 'updatedAt', 'id', 'computerName', 'groupId', 'osType', 'osName', 'uuid', 'scanStatus', 'isDecommissioned', 'decommissionedAt', 'isUninstalled', 'threatMitigationStatus', 'threatResolved', 'threatContentHash', 'threatCreatedAt', 'registeredAt', 'lastActiveDate', 'isActive', 'isPendingUninstall', 'activeThreats', 'isUpToDate', 'agentVersion', 'osArch', 'machineType', 'networkStatus', 'domain', 'mitigationMode', 'mitigationModeSuspicious', 'encryptedApplications', 'totalMemory', 'cpuCount', 'coreCount', 'externalIp', 'lastLoggedInUserName', 'groupName', 'networkInterfacePhysical', 'siteId', 'siteName', 'infected', 'threatRebootRequired', 'consoleMigrationStatus', 'appsVulnerabilityStatus', 'accountName', 'externalId', 'installerType', 'rangerVersion', 'operationalState', 'remoteProfilingState', 'networkQuarantineEnabled', 'firewallEnabled', 'locationEnabled', 'cloudAccount', 'cloudImage', 'cloudInstanceId', 'cloudInstanceSize', 'cloudLocation', 'cloudNetwork', 'cloudProvider', 'clusterName', 'kubernetesVersion', 'kubernetesType', 'agentNamespace', 'agentPodName', 'serialNumber', 'cpuId', 'fullDiskScanLastUpdatedAt', 'lastSuccessfulScanDate', 'ecsType', 'ecsVersion', 'ecsClusterName', 'ecsTaskArn', 'ecsTaskAvailabilityZone', 'ecsServiceName', 'ecsServiceArn', 'ecsTaskDefinitionFamily', 'ecsTaskDefinitionRevision', 'ecsTaskDefinitionArn', 'isAdConnector', 'activeProtection', 'pacFileUsage', 'proxyMethod', 'isMgmtProxyEnabled', 'console', 'mgmtProxyAddress', 'isEventSearchProxyEnabled', 'deepVisibility', 'eventSearchAddress', 'entraId', 'agentOperatingMode')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$FilteredGroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$FilteredSiteIds,

        [Parameter(Mandatory = $false)]
        [Alias('registeredAt__between')]
        [string]$RegisteredAtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('lastActiveDate__between')]
        [string]$LastActiveDateBetween,

        [Parameter(Mandatory = $false)]
        [Alias('lastSuccessfulScanDate__between')]
        [string]$LastSuccessfulScanDateBetween,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsActive,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsPendingUninstall,

        [Parameter(Mandatory = $false)]
        [bool]$Infected,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsUpToDate,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentVersions,

        [Parameter(Mandatory = $false)]
        [string[]]$AgentVersionsNin,

        [Parameter(Mandatory = $false)]
        [string[]]$RangerVersions,

        [Parameter(Mandatory = $false)]
        [string[]]$RangerVersionsNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('32 bit', '64 bit', 'ARM64')]
        [string]$OsArch,

        [Parameter(Mandatory = $false)]
        [ValidateSet('32 bit', '64 bit', 'ARM64')]
        [string[]]$OsArches,

        [Parameter(Mandatory = $false)]
        [ValidateSet('32 bit', '64 bit', 'ARM64')]
        [string[]]$OsArchesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'started', 'aborted', 'finished')]
        [string[]]$ScanStatuses,

        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'started', 'aborted', 'finished')]
        [string[]]$ScanStatusesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper')]
        [string[]]$MachineTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper')]
        [string[]]$MachineTypesNin,

        [Parameter(Mandatory = $false)]
        [string[]]$StorageTypes,

        [Parameter(Mandatory = $false)]
        [string[]]$StorageTypesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('connected', 'disconnected', 'connecting', 'disconnecting')]
        [string[]]$NetworkStatuses,

        [Parameter(Mandatory = $false)]
        [ValidateSet('connected', 'disconnected', 'connecting', 'disconnecting')]
        [string[]]$NetworkStatusesNin,

        [Parameter(Mandatory = $false)]
        [string[]]$Domains,

        [Parameter(Mandatory = $false)]
        [string[]]$DomainsNin,

        [Parameter(Mandatory = $false)]
        [bool[]]$EncryptedApplications,

        [Parameter(Mandatory = $false)]
        [Alias('totalMemory__between')]
        [string]$TotalMemoryBetween,

        [Parameter(Mandatory = $false)]
        [Alias('coreCount__between')]
        [string]$CoreCountBetween,

        [Parameter(Mandatory = $false)]
        [Alias('cpuCount__between')]
        [string]$CpuCountBetween,

        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'user_action_needed', 'reboot_needed', 'upgrade_needed', 'incompatible_os', 'unprotected', 'rebootless_without_dynamic_detection', 'extended_exclusions_partially_accepted', 'reboot_required', 'pending_deprecation', 'ne_not_running', 'ne_cf_not_active', 'pending_performance_insights', 'prompt_security_certificate_missing', 'prompt_security_certificate_expired', 'reboot_category', 'missing_permissions_category', 'agent_suppressed_category', 'incompatible_os_category', 'unprotected_category', 'partial_functionality', 'performance_insights')]
        [string[]]$UserActionsNeeded,

        [Parameter(Mandatory = $false)]
        [ValidateSet('user_action_needed_fda', 'user_action_needed_rs_fda', 'user_action_needed_fda_helper', 'user_action_needed_fda_sentineld', 'user_action_needed_bluetooth_per', 'user_action_needed_network', 'user_action_needed_notifications')]
        [string[]]$MissingPermissions,

        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'user_action_needed', 'reboot_needed', 'upgrade_needed', 'incompatible_os', 'unprotected', 'rebootless_without_dynamic_detection', 'extended_exclusions_partially_accepted', 'reboot_required', 'pending_deprecation', 'ne_not_running', 'ne_cf_not_active', 'pending_performance_insights', 'prompt_security_certificate_missing', 'prompt_security_certificate_expired', 'reboot_category', 'missing_permissions_category', 'agent_suppressed_category', 'incompatible_os_category', 'unprotected_category', 'partial_functionality', 'performance_insights')]
        [string[]]$UserActionsNeededNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('user_action_needed_fda', 'user_action_needed_rs_fda', 'user_action_needed_fda_helper', 'user_action_needed_fda_sentineld', 'user_action_needed_bluetooth_per', 'user_action_needed_network', 'user_action_needed_notifications')]
        [string[]]$MissingPermissionsNin,

        [Parameter(Mandatory = $false)]
        [string]$AdQuery,

        [Parameter(Mandatory = $false)]
        [bool]$HasLocalConfiguration,

        [Parameter(Mandatory = $false)]
        [ValidateSet('N/A', 'Pending', 'Migrated', 'Failed')]
        [string[]]$ConsoleMigrationStatuses,

        [Parameter(Mandatory = $false)]
        [ValidateSet('N/A', 'Pending', 'Migrated', 'Failed')]
        [string[]]$ConsoleMigrationStatusesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('optimized', 'standard')]
        [string[]]$AgentOperatingModes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('optimized', 'standard')]
        [string[]]$AgentOperatingModesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('patch_required', 'up_to_date', 'not_applicable')]
        [string[]]$AppsVulnerabilityStatuses,

        [Parameter(Mandatory = $false)]
        [ValidateSet('patch_required', 'up_to_date', 'not_applicable')]
        [string[]]$AppsVulnerabilityStatusesNin,

        [Parameter(Mandatory = $false)]
        [string[]]$LocationIds,

        [Parameter(Mandatory = $false)]
        [string[]]$LocationIdsNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('.msi', '.exe', '.deb', '.rpm', '.bsx', '.pkg', '.img', 'unknown', '.tar', '.zip', '.gz', '.xz')]
        [string[]]$InstallerTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('.msi', '.exe', '.deb', '.rpm', '.bsx', '.pkg', '.img', 'unknown', '.tar', '.zip', '.gz', '.xz')]
        [string[]]$InstallerTypesNin,

        [Parameter(Mandatory = $false)]
        [string[]]$OperationalStates,

        [Parameter(Mandatory = $false)]
        [string[]]$OperationalStatesNin,

        [Parameter(Mandatory = $false)]
        [string[]]$RemoteProfilingStates,

        [Parameter(Mandatory = $false)]
        [string[]]$RemoteProfilingStatesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('NotApplicable', 'Enabled', 'Disabled')]
        [string[]]$RangerStatuses,

        [Parameter(Mandatory = $false)]
        [ValidateSet('NotApplicable', 'Enabled', 'Disabled')]
        [string[]]$RangerStatusesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('NotApplicable', 'Enabled', 'Disabled')]
        [string]$RangerStatus,

        [Parameter(Mandatory = $false)]
        [bool[]]$ThreatRebootRequired,

        [Parameter(Mandatory = $false)]
        [bool[]]$NetworkQuarantineEnabled,

        [Parameter(Mandatory = $false)]
        [bool[]]$FirewallEnabled,

        [Parameter(Mandatory = $false)]
        [bool[]]$LocationEnabled,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudProvider,

        [Parameter(Mandatory = $false)]
        [string[]]$CloudProviderNin,

        [Parameter(Mandatory = $false)]
        [string]$TagsData,

        [Parameter(Mandatory = $false)]
        [bool]$HasTags,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsAdConnector,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsHyperAutomate,

        [Parameter(Mandatory = $false)]
        [ValidateSet('edr', 'idr')]
        [string[]]$ActiveProtection,

        [Parameter(Mandatory = $false)]
        [hashtable]$ContainerizedWorkloadCounts,

        [Parameter(Mandatory = $false)]
        [bool[]]$HasContainerizedWorkload,

        [Parameter(Mandatory = $false)]
        [string[]]$PacFileUsage,

        [Parameter(Mandatory = $false)]
        [string[]]$ProxyMethod,

        [Parameter(Mandatory = $false)]
        [string[]]$ProxyMethodNin,

        [Parameter(Mandatory = $false)]
        [string[]]$IsMgmtProxyEnabled,

        [Parameter(Mandatory = $false)]
        [string[]]$IsEventSearchProxyEnabled,

        [Parameter(Mandatory = $false)]
        [Alias('externalIp__contains')]
        [string[]]$ExternalIpContains,

        [Parameter(Mandatory = $false)]
        [Alias('computerName__contains')]
        [string[]]$ComputerNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('networkInterfaceInet__contains')]
        [string[]]$NetworkInterfaceInetContains,

        [Parameter(Mandatory = $false)]
        [Alias('networkInterfacePhysical__contains')]
        [string[]]$NetworkInterfacePhysicalContains,

        [Parameter(Mandatory = $false)]
        [Alias('networkInterfaceGatewayMacAddress__contains')]
        [string[]]$NetworkInterfaceGatewayMacAddressContains,

        [Parameter(Mandatory = $false)]
        [Alias('lastLoggedInUserName__contains')]
        [string[]]$LastLoggedInUserNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('osVersion__contains')]
        [string[]]$OsVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('adQuery__contains')]
        [string[]]$AdQueryContains,

        [Parameter(Mandatory = $false)]
        [Alias('adUserName__contains')]
        [string[]]$AdUserNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('adUserMember__contains')]
        [string[]]$AdUserMemberContains,

        [Parameter(Mandatory = $false)]
        [Alias('adUserQuery__contains')]
        [string[]]$AdUserQueryContains,

        [Parameter(Mandatory = $false)]
        [Alias('adComputerName__contains')]
        [string[]]$AdComputerNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('adComputerMember__contains')]
        [string[]]$AdComputerMemberContains,

        [Parameter(Mandatory = $false)]
        [Alias('adComputerQuery__contains')]
        [string[]]$AdComputerQueryContains,

        [Parameter(Mandatory = $false)]
        [Alias('uuid__contains')]
        [string[]]$UuidContains,

        [Parameter(Mandatory = $false)]
        [Alias('externalId__contains')]
        [string[]]$ExternalIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('awsRole__contains')]
        [string[]]$AwsRoleContains,

        [Parameter(Mandatory = $false)]
        [Alias('awsSecurityGroups__contains')]
        [string[]]$AwsSecurityGroupsContains,

        [Parameter(Mandatory = $false)]
        [Alias('awsSubnetIds__contains')]
        [string[]]$AwsSubnetIdsContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentNamespace__contains')]
        [string[]]$AgentNamespaceContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentPodName__contains')]
        [string[]]$AgentPodNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('azureResourceGroup__contains')]
        [string[]]$AzureResourceGroupContains,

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
        [Alias('cloudTags__contains')]
        [string[]]$CloudTagsContains,

        [Parameter(Mandatory = $false)]
        [Alias('clusterName__contains')]
        [string[]]$ClusterNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('gcpServiceAccount__contains')]
        [string[]]$GcpServiceAccountContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNodeLabels__contains')]
        [string[]]$K8sNodeLabelsContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNodeName__contains')]
        [string[]]$K8sNodeNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sType__contains')]
        [string[]]$K8sTypeContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sVersion__contains')]
        [string[]]$K8sVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('liveUpdateId__contains')]
        [string[]]$LiveUpdateIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('serialNumber__contains')]
        [string[]]$SerialNumberContains,

        [Parameter(Mandatory = $false)]
        [Alias('entraId__contains')]
        [string[]]$EntraIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('agentOperatingMode__contains')]
        [string[]]$AgentOperatingModeContains,

        [Parameter(Mandatory = $false)]
        [Alias('cpuId__contains')]
        [string[]]$CpuIdContains,

        [Parameter(Mandatory = $false)]
        [Alias('ecsType__contains')]
        [string[]]$EcsTypeContains,

        [Parameter(Mandatory = $false)]
        [Alias('ecsVersion__contains')]
        [string[]]$EcsVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('ecsClusterName__contains')]
        [string[]]$EcsClusterNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('ecsTaskArn__contains')]
        [string[]]$EcsTaskArnContains,

        [Parameter(Mandatory = $false)]
        [Alias('ecsTaskAvailabilityZone__contains')]
        [string[]]$EcsTaskAvailabilityZoneContains,

        [Parameter(Mandatory = $false)]
        [Alias('ecsServiceName__contains')]
        [string[]]$EcsServiceNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('ecsServiceArn__contains')]
        [string[]]$EcsServiceArnContains,

        [Parameter(Mandatory = $false)]
        [Alias('ecsTaskDefinitionFamily__contains')]
        [string[]]$EcsTaskDefinitionFamilyContains,

        [Parameter(Mandatory = $false)]
        [Alias('ecsTaskDefinitionRevision__contains')]
        [string[]]$EcsTaskDefinitionRevisionContains,

        [Parameter(Mandatory = $false)]
        [Alias('ecsTaskDefinitionArn__contains')]
        [string[]]$EcsTaskDefinitionArnContains,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsDecommissioned,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsUninstalled,

        [Parameter(Mandatory = $false)]
        [Alias('computerNameOrUuid__contains')]
        [string[]]$ComputerNameOrUuidContains,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$IdsNin,

        [Parameter(Mandatory = $false)]
        [string]$FilterId,

        [Parameter(Mandatory = $false)]
        [Alias('decommissionedAt__gte')]
        [string]$DecommissionedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('decommissionedAt__lt')]
        [string]$DecommissionedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('decommissionedAt__lte')]
        [string]$DecommissionedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('decommissionedAt__gt')]
        [string]$DecommissionedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('decommissionedAt__between')]
        [string]$DecommissionedAtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lt')]
        [string]$UpdatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lte')]
        [string]$UpdatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gt')]
        [string]$UpdatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gte')]
        [string]$UpdatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__between')]
        [string]$UpdatedAtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('computerName__like')]
        [string]$ComputerNameLike,

        [Parameter(Mandatory = $false)]
        [string]$ComputerName,

        [Parameter(Mandatory = $false)]
        [Alias('agentVersion__lt')]
        [string]$AgentVersionLt,

        [Parameter(Mandatory = $false)]
        [Alias('agentVersion__lte')]
        [string]$AgentVersionLte,

        [Parameter(Mandatory = $false)]
        [Alias('agentVersion__gt')]
        [string]$AgentVersionGt,

        [Parameter(Mandatory = $false)]
        [Alias('agentVersion__gte')]
        [string]$AgentVersionGte,

        [Parameter(Mandatory = $false)]
        [Alias('agentVersion__between')]
        [string]$AgentVersionBetween,

        [Parameter(Mandatory = $false)]
        [string]$Uuid,

        [Parameter(Mandatory = $false)]
        [string[]]$Uuids,

        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'started', 'aborted', 'finished')]
        [string]$ScanStatus,

        [Parameter(Mandatory = $false)]
        [ValidateSet('mitigated', 'blocked', 'active', 'suspicious', 'pending', 'suspicious_resolved')]
        [string]$ThreatMitigationStatus,

        [Parameter(Mandatory = $false)]
        [bool]$ThreatResolved,

        [Parameter(Mandatory = $false)]
        [bool]$ThreatHidden,

        [Parameter(Mandatory = $false)]
        [string]$ThreatContentHash,

        [Parameter(Mandatory = $false)]
        [Alias('threatCreatedAt__lt')]
        [string]$ThreatCreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('threatCreatedAt__lte')]
        [string]$ThreatCreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('threatCreatedAt__gt')]
        [string]$ThreatCreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('threatCreatedAt__gte')]
        [string]$ThreatCreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('threatCreatedAt__between')]
        [string]$ThreatCreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [int64]$ActiveThreats,

        [Parameter(Mandatory = $false)]
        [Alias('activeThreats__gt')]
        [int64]$ActiveThreatsGt,

        [Parameter(Mandatory = $false)]
        [ValidateSet('detect', 'protect')]
        [string]$MitigationMode,

        [Parameter(Mandatory = $false)]
        [ValidateSet('detect', 'protect')]
        [string]$MitigationModeSuspicious,

        [Parameter(Mandatory = $false)]
        [Alias('registeredAt__lt')]
        [string]$RegisteredAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('registeredAt__lte')]
        [string]$RegisteredAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('registeredAt__gt')]
        [string]$RegisteredAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('registeredAt__gte')]
        [string]$RegisteredAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('lastActiveDate__lt')]
        [string]$LastActiveDateLt,

        [Parameter(Mandatory = $false)]
        [Alias('lastActiveDate__lte')]
        [string]$LastActiveDateLte,

        [Parameter(Mandatory = $false)]
        [Alias('lastActiveDate__gt')]
        [string]$LastActiveDateGt,

        [Parameter(Mandatory = $false)]
        [Alias('lastActiveDate__gte')]
        [string]$LastActiveDateGte,

        [Parameter(Mandatory = $false)]
        [Alias('lastSuccessfulScanDate__lt')]
        [string]$LastSuccessfulScanDateLt,

        [Parameter(Mandatory = $false)]
        [Alias('lastSuccessfulScanDate__lte')]
        [string]$LastSuccessfulScanDateLte,

        [Parameter(Mandatory = $false)]
        [Alias('lastSuccessfulScanDate__gt')]
        [string]$LastSuccessfulScanDateGt,

        [Parameter(Mandatory = $false)]
        [Alias('lastSuccessfulScanDate__gte')]
        [string]$LastSuccessfulScanDateGte,

        [Parameter(Mandatory = $false)]
        [Alias('coreCount__lt')]
        [int64]$CoreCountLt,

        [Parameter(Mandatory = $false)]
        [Alias('coreCount__lte')]
        [int64]$CoreCountLte,

        [Parameter(Mandatory = $false)]
        [Alias('coreCount__gt')]
        [int64]$CoreCountGt,

        [Parameter(Mandatory = $false)]
        [Alias('coreCount__gte')]
        [int64]$CoreCountGte,

        [Parameter(Mandatory = $false)]
        [Alias('cpuCount__lt')]
        [int64]$CpuCountLt,

        [Parameter(Mandatory = $false)]
        [Alias('cpuCount__lte')]
        [int64]$CpuCountLte,

        [Parameter(Mandatory = $false)]
        [Alias('cpuCount__gt')]
        [int64]$CpuCountGt,

        [Parameter(Mandatory = $false)]
        [Alias('cpuCount__gte')]
        [int64]$CpuCountGte,

        [Parameter(Mandatory = $false)]
        [Alias('totalMemory__lt')]
        [int64]$TotalMemoryLt,

        [Parameter(Mandatory = $false)]
        [Alias('totalMemory__lte')]
        [int64]$TotalMemoryLte,

        [Parameter(Mandatory = $false)]
        [Alias('totalMemory__gt')]
        [int64]$TotalMemoryGt,

        [Parameter(Mandatory = $false)]
        [Alias('totalMemory__gte')]
        [int64]$TotalMemoryGte,

        [Parameter(Mandatory = $false)]
        [ValidateSet('N/A', 'Pending', 'Migrated', 'Failed')]
        [string]$MigrationStatus,

        [Parameter(Mandatory = $false)]
        [string]$GatewayIp,

        [Parameter(Mandatory = $false)]
        [string]$CsvFilterId,

        [Parameter(Mandatory = $false)]
        [ValidateSet('none', 'pro', 'ars')]
        [string]$RsoLevel,

        [Parameter(Mandatory = $false)]
        [bool]$RemoteOpsForensicsSupported,

        [Parameter(Mandatory = $false)]
        [Alias('windowsOsRevision__gte')]
        [int64]$WindowsOsRevisionGte,

        [Parameter(Mandatory = $false)]
        [Alias('windowsOsRevision__lte')]
        [int64]$WindowsOsRevisionLte,

        [Parameter(Mandatory = $false)]
        [string[]]$RsoLevels,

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

        $ResourceUri = "/web/api/v2.1/agents"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'RegisteredAtBetween' = 'registeredAt__between'; 'LastActiveDateBetween' = 'lastActiveDate__between'; 'LastSuccessfulScanDateBetween' = 'lastSuccessfulScanDate__between'; 'TotalMemoryBetween' = 'totalMemory__between'; 'CoreCountBetween' = 'coreCount__between'; 'CpuCountBetween' = 'cpuCount__between'; 'ExternalIpContains' = 'externalIp__contains'; 'ComputerNameContains' = 'computerName__contains'; 'NetworkInterfaceInetContains' = 'networkInterfaceInet__contains'; 'NetworkInterfacePhysicalContains' = 'networkInterfacePhysical__contains'; 'NetworkInterfaceGatewayMacAddressContains' = 'networkInterfaceGatewayMacAddress__contains'; 'LastLoggedInUserNameContains' = 'lastLoggedInUserName__contains'; 'OsVersionContains' = 'osVersion__contains'; 'AdQueryContains' = 'adQuery__contains'; 'AdUserNameContains' = 'adUserName__contains'; 'AdUserMemberContains' = 'adUserMember__contains'; 'AdUserQueryContains' = 'adUserQuery__contains'; 'AdComputerNameContains' = 'adComputerName__contains'; 'AdComputerMemberContains' = 'adComputerMember__contains'; 'AdComputerQueryContains' = 'adComputerQuery__contains'; 'UuidContains' = 'uuid__contains'; 'ExternalIdContains' = 'externalId__contains'; 'AwsRoleContains' = 'awsRole__contains'; 'AwsSecurityGroupsContains' = 'awsSecurityGroups__contains'; 'AwsSubnetIdsContains' = 'awsSubnetIds__contains'; 'AgentNamespaceContains' = 'agentNamespace__contains'; 'AgentPodNameContains' = 'agentPodName__contains'; 'AzureResourceGroupContains' = 'azureResourceGroup__contains'; 'CloudAccountContains' = 'cloudAccount__contains'; 'CloudImageContains' = 'cloudImage__contains'; 'CloudInstanceIdContains' = 'cloudInstanceId__contains'; 'CloudInstanceSizeContains' = 'cloudInstanceSize__contains'; 'CloudLocationContains' = 'cloudLocation__contains'; 'CloudNetworkContains' = 'cloudNetwork__contains'; 'CloudTagsContains' = 'cloudTags__contains'; 'ClusterNameContains' = 'clusterName__contains'; 'GcpServiceAccountContains' = 'gcpServiceAccount__contains'; 'K8sNodeLabelsContains' = 'k8sNodeLabels__contains'; 'K8sNodeNameContains' = 'k8sNodeName__contains'; 'K8sTypeContains' = 'k8sType__contains'; 'K8sVersionContains' = 'k8sVersion__contains'; 'LiveUpdateIdContains' = 'liveUpdateId__contains'; 'SerialNumberContains' = 'serialNumber__contains'; 'EntraIdContains' = 'entraId__contains'; 'AgentOperatingModeContains' = 'agentOperatingMode__contains'; 'CpuIdContains' = 'cpuId__contains'; 'EcsTypeContains' = 'ecsType__contains'; 'EcsVersionContains' = 'ecsVersion__contains'; 'EcsClusterNameContains' = 'ecsClusterName__contains'; 'EcsTaskArnContains' = 'ecsTaskArn__contains'; 'EcsTaskAvailabilityZoneContains' = 'ecsTaskAvailabilityZone__contains'; 'EcsServiceNameContains' = 'ecsServiceName__contains'; 'EcsServiceArnContains' = 'ecsServiceArn__contains'; 'EcsTaskDefinitionFamilyContains' = 'ecsTaskDefinitionFamily__contains'; 'EcsTaskDefinitionRevisionContains' = 'ecsTaskDefinitionRevision__contains'; 'EcsTaskDefinitionArnContains' = 'ecsTaskDefinitionArn__contains'; 'ComputerNameOrUuidContains' = 'computerNameOrUuid__contains'; 'DecommissionedAtGte' = 'decommissionedAt__gte'; 'DecommissionedAtLt' = 'decommissionedAt__lt'; 'DecommissionedAtLte' = 'decommissionedAt__lte'; 'DecommissionedAtGt' = 'decommissionedAt__gt'; 'DecommissionedAtBetween' = 'decommissionedAt__between'; 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between'; 'UpdatedAtLt' = 'updatedAt__lt'; 'UpdatedAtLte' = 'updatedAt__lte'; 'UpdatedAtGt' = 'updatedAt__gt'; 'UpdatedAtGte' = 'updatedAt__gte'; 'UpdatedAtBetween' = 'updatedAt__between'; 'ComputerNameLike' = 'computerName__like'; 'AgentVersionLt' = 'agentVersion__lt'; 'AgentVersionLte' = 'agentVersion__lte'; 'AgentVersionGt' = 'agentVersion__gt'; 'AgentVersionGte' = 'agentVersion__gte'; 'AgentVersionBetween' = 'agentVersion__between'; 'ThreatCreatedAtLt' = 'threatCreatedAt__lt'; 'ThreatCreatedAtLte' = 'threatCreatedAt__lte'; 'ThreatCreatedAtGt' = 'threatCreatedAt__gt'; 'ThreatCreatedAtGte' = 'threatCreatedAt__gte'; 'ThreatCreatedAtBetween' = 'threatCreatedAt__between'; 'ActiveThreatsGt' = 'activeThreats__gt'; 'RegisteredAtLt' = 'registeredAt__lt'; 'RegisteredAtLte' = 'registeredAt__lte'; 'RegisteredAtGt' = 'registeredAt__gt'; 'RegisteredAtGte' = 'registeredAt__gte'; 'LastActiveDateLt' = 'lastActiveDate__lt'; 'LastActiveDateLte' = 'lastActiveDate__lte'; 'LastActiveDateGt' = 'lastActiveDate__gt'; 'LastActiveDateGte' = 'lastActiveDate__gte'; 'LastSuccessfulScanDateLt' = 'lastSuccessfulScanDate__lt'; 'LastSuccessfulScanDateLte' = 'lastSuccessfulScanDate__lte'; 'LastSuccessfulScanDateGt' = 'lastSuccessfulScanDate__gt'; 'LastSuccessfulScanDateGte' = 'lastSuccessfulScanDate__gte'; 'CoreCountLt' = 'coreCount__lt'; 'CoreCountLte' = 'coreCount__lte'; 'CoreCountGt' = 'coreCount__gt'; 'CoreCountGte' = 'coreCount__gte'; 'CpuCountLt' = 'cpuCount__lt'; 'CpuCountLte' = 'cpuCount__lte'; 'CpuCountGt' = 'cpuCount__gt'; 'CpuCountGte' = 'cpuCount__gte'; 'TotalMemoryLt' = 'totalMemory__lt'; 'TotalMemoryLte' = 'totalMemory__lte'; 'TotalMemoryGt' = 'totalMemory__gt'; 'TotalMemoryGte' = 'totalMemory__gte'; 'WindowsOsRevisionGte' = 'windowsOsRevision__gte'; 'WindowsOsRevisionLte' = 'windowsOsRevision__lte' }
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

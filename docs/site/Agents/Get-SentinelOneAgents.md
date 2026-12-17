---
document type: cmdlet
external help file: Celerium.SentinelOne-Help.xml
grand_parent: Agents
HelpUri: https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgents.html
Locale: en-US
Module Name: Celerium.SentinelOne
parent: GET
PlatyPS schema version: 2024-05-01
title: Get-SentinelOneAgents
---

# Get-SentinelOneAgents

## SYNOPSIS

Get Agents

## SYNTAX

### __AllParameterSets

```
Get-SentinelOneAgents [[-Skip] <long>] [[-Limit] <long>] [[-Cursor] <string>] [[-CountOnly] <bool>]
 [[-SkipCount] <bool>] [[-SortBy] <string>] [[-SortOrder] <string>] [[-SiteIds] <string[]>]
 [[-AccountIds] <string[]>] [[-GroupIds] <string[]>] [[-FilteredGroupIds] <string[]>]
 [[-FilteredSiteIds] <string[]>] [[-RegisteredAtBetween] <string>]
 [[-LastActiveDateBetween] <string>] [[-LastSuccessfulScanDateBetween] <string>]
 [[-IsActive] <bool[]>] [[-IsPendingUninstall] <bool[]>] [[-Infected] <bool>]
 [[-IsUpToDate] <bool[]>] [[-Query] <string>] [[-AgentVersions] <string[]>]
 [[-AgentVersionsNin] <string[]>] [[-RangerVersions] <string[]>] [[-RangerVersionsNin] <string[]>]
 [[-OsArch] <string>] [[-OsArches] <string[]>] [[-OsArchesNin] <string[]>] [[-OsTypes] <string[]>]
 [[-OsTypesNin] <string[]>] [[-ScanStatuses] <string[]>] [[-ScanStatusesNin] <string[]>]
 [[-MachineTypes] <string[]>] [[-MachineTypesNin] <string[]>] [[-StorageTypes] <string[]>]
 [[-StorageTypesNin] <string[]>] [[-NetworkStatuses] <string[]>] [[-NetworkStatusesNin] <string[]>]
 [[-Domains] <string[]>] [[-DomainsNin] <string[]>] [[-EncryptedApplications] <bool[]>]
 [[-TotalMemoryBetween] <string>] [[-CoreCountBetween] <string>] [[-CpuCountBetween] <string>]
 [[-UserActionsNeeded] <string[]>] [[-MissingPermissions] <string[]>]
 [[-UserActionsNeededNin] <string[]>] [[-MissingPermissionsNin] <string[]>] [[-AdQuery] <string>]
 [[-HasLocalConfiguration] <bool>] [[-ConsoleMigrationStatuses] <string[]>]
 [[-ConsoleMigrationStatusesNin] <string[]>] [[-AgentOperatingModes] <string[]>]
 [[-AgentOperatingModesNin] <string[]>] [[-AppsVulnerabilityStatuses] <string[]>]
 [[-AppsVulnerabilityStatusesNin] <string[]>] [[-LocationIds] <string[]>]
 [[-LocationIdsNin] <string[]>] [[-InstallerTypes] <string[]>] [[-InstallerTypesNin] <string[]>]
 [[-OperationalStates] <string[]>] [[-OperationalStatesNin] <string[]>]
 [[-RemoteProfilingStates] <string[]>] [[-RemoteProfilingStatesNin] <string[]>]
 [[-RangerStatuses] <string[]>] [[-RangerStatusesNin] <string[]>] [[-RangerStatus] <string>]
 [[-ThreatRebootRequired] <bool[]>] [[-NetworkQuarantineEnabled] <bool[]>]
 [[-FirewallEnabled] <bool[]>] [[-LocationEnabled] <bool[]>] [[-CloudProvider] <string[]>]
 [[-CloudProviderNin] <string[]>] [[-TagsData] <string>] [[-HasTags] <bool>]
 [[-IsAdConnector] <bool[]>] [[-IsHyperAutomate] <bool[]>] [[-ActiveProtection] <string[]>]
 [[-ContainerizedWorkloadCounts] <hashtable>] [[-HasContainerizedWorkload] <bool[]>]
 [[-PacFileUsage] <string[]>] [[-ProxyMethod] <string[]>] [[-ProxyMethodNin] <string[]>]
 [[-IsMgmtProxyEnabled] <string[]>] [[-IsEventSearchProxyEnabled] <string[]>]
 [[-ExternalIpContains] <string[]>] [[-ComputerNameContains] <string[]>]
 [[-NetworkInterfaceInetContains] <string[]>] [[-NetworkInterfacePhysicalContains] <string[]>]
 [[-NetworkInterfaceGatewayMacAddressContains] <string[]>]
 [[-LastLoggedInUserNameContains] <string[]>] [[-OsVersionContains] <string[]>]
 [[-AdQueryContains] <string[]>] [[-AdUserNameContains] <string[]>]
 [[-AdUserMemberContains] <string[]>] [[-AdUserQueryContains] <string[]>]
 [[-AdComputerNameContains] <string[]>] [[-AdComputerMemberContains] <string[]>]
 [[-AdComputerQueryContains] <string[]>] [[-UuidContains] <string[]>]
 [[-ExternalIdContains] <string[]>] [[-AwsRoleContains] <string[]>]
 [[-AwsSecurityGroupsContains] <string[]>] [[-AwsSubnetIdsContains] <string[]>]
 [[-AgentNamespaceContains] <string[]>] [[-AgentPodNameContains] <string[]>]
 [[-AzureResourceGroupContains] <string[]>] [[-CloudAccountContains] <string[]>]
 [[-CloudImageContains] <string[]>] [[-CloudInstanceIdContains] <string[]>]
 [[-CloudInstanceSizeContains] <string[]>] [[-CloudLocationContains] <string[]>]
 [[-CloudNetworkContains] <string[]>] [[-CloudTagsContains] <string[]>]
 [[-ClusterNameContains] <string[]>] [[-GcpServiceAccountContains] <string[]>]
 [[-K8sNodeLabelsContains] <string[]>] [[-K8sNodeNameContains] <string[]>]
 [[-K8sTypeContains] <string[]>] [[-K8sVersionContains] <string[]>]
 [[-LiveUpdateIdContains] <string[]>] [[-SerialNumberContains] <string[]>]
 [[-EntraIdContains] <string[]>] [[-AgentOperatingModeContains] <string[]>]
 [[-CpuIdContains] <string[]>] [[-EcsTypeContains] <string[]>] [[-EcsVersionContains] <string[]>]
 [[-EcsClusterNameContains] <string[]>] [[-EcsTaskArnContains] <string[]>]
 [[-EcsTaskAvailabilityZoneContains] <string[]>] [[-EcsServiceNameContains] <string[]>]
 [[-EcsServiceArnContains] <string[]>] [[-EcsTaskDefinitionFamilyContains] <string[]>]
 [[-EcsTaskDefinitionRevisionContains] <string[]>] [[-EcsTaskDefinitionArnContains] <string[]>]
 [[-IsDecommissioned] <bool[]>] [[-IsUninstalled] <bool[]>]
 [[-ComputerNameOrUuidContains] <string[]>] [[-Ids] <string[]>] [[-IdsNin] <string[]>]
 [[-FilterId] <string>] [[-DecommissionedAtGte] <string>] [[-DecommissionedAtLt] <string>]
 [[-DecommissionedAtLte] <string>] [[-DecommissionedAtGt] <string>]
 [[-DecommissionedAtBetween] <string>] [[-CreatedAtLt] <string>] [[-CreatedAtLte] <string>]
 [[-CreatedAtGt] <string>] [[-CreatedAtGte] <string>] [[-CreatedAtBetween] <string>]
 [[-UpdatedAtLt] <string>] [[-UpdatedAtLte] <string>] [[-UpdatedAtGt] <string>]
 [[-UpdatedAtGte] <string>] [[-UpdatedAtBetween] <string>] [[-ComputerNameLike] <string>]
 [[-ComputerName] <string>] [[-AgentVersionLt] <string>] [[-AgentVersionLte] <string>]
 [[-AgentVersionGt] <string>] [[-AgentVersionGte] <string>] [[-AgentVersionBetween] <string>]
 [[-Uuid] <string>] [[-Uuids] <string[]>] [[-ScanStatus] <string>]
 [[-ThreatMitigationStatus] <string>] [[-ThreatResolved] <bool>] [[-ThreatHidden] <bool>]
 [[-ThreatContentHash] <string>] [[-ThreatCreatedAtLt] <string>] [[-ThreatCreatedAtLte] <string>]
 [[-ThreatCreatedAtGt] <string>] [[-ThreatCreatedAtGte] <string>]
 [[-ThreatCreatedAtBetween] <string>] [[-ActiveThreats] <long>] [[-ActiveThreatsGt] <long>]
 [[-MitigationMode] <string>] [[-MitigationModeSuspicious] <string>] [[-RegisteredAtLt] <string>]
 [[-RegisteredAtLte] <string>] [[-RegisteredAtGt] <string>] [[-RegisteredAtGte] <string>]
 [[-LastActiveDateLt] <string>] [[-LastActiveDateLte] <string>] [[-LastActiveDateGt] <string>]
 [[-LastActiveDateGte] <string>] [[-LastSuccessfulScanDateLt] <string>]
 [[-LastSuccessfulScanDateLte] <string>] [[-LastSuccessfulScanDateGt] <string>]
 [[-LastSuccessfulScanDateGte] <string>] [[-CoreCountLt] <long>] [[-CoreCountLte] <long>]
 [[-CoreCountGt] <long>] [[-CoreCountGte] <long>] [[-CpuCountLt] <long>] [[-CpuCountLte] <long>]
 [[-CpuCountGt] <long>] [[-CpuCountGte] <long>] [[-TotalMemoryLt] <long>] [[-TotalMemoryLte] <long>]
 [[-TotalMemoryGt] <long>] [[-TotalMemoryGte] <long>] [[-MigrationStatus] <string>]
 [[-GatewayIp] <string>] [[-CsvFilterId] <string>] [[-RsoLevel] <string>]
 [[-RemoteOpsForensicsSupported] <bool>] [[-WindowsOsRevisionGte] <long>]
 [[-WindowsOsRevisionLte] <long>] [[-RsoLevels] <string[]>] [-AllResults] [-Raw]
 [<CommonParameters>]
```

## ALIASES

This cmdlet has the following aliases,
  - Get-S1Agents

## DESCRIPTION

The Get-SentinelOneAgents cmdlet invokes the GET method of the /web/api/v2.1/agents endpoint (Get Agents)

Get the Agents, and their data, that match the filter.
This command gives the Agent ID, which you can use in other commands.
To save the list and data to a CSV file, use "export/agents".

## EXAMPLES

### EXAMPLE 1

```powershell
Get-SentinelOneAgents
```

Returns the result of the /web/api/v2.1/agents endpoint

### EXAMPLE 2

```powershell
Get-SentinelOneAgents -SiteIds '1234567890' -Limit 10
```

Returns the result of the /web/api/v2.1/agents endpoint limited to the defined SiteIds scope

### EXAMPLE 3

```powershell
Get-SentinelOneAgents -AllResults
```

Returns every item from the /web/api/v2.1/agents endpoint by following the pagination cursor

## PARAMETERS

### -AccountIds

List of Account IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

### -ActiveProtection

Included agent active protections.
Example: "edr,idr".

Allowed values:
'edr', 'idr'

```yaml
Type: System.String[]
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

### -ActiveThreats

Include Agents with this amount of active threats.
Example: "3".

```yaml
Type: System.Int64
DefaultValue: 0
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

### -ActiveThreatsGt

Include Agents with at least this amount of active threats.
Example: "5".

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- activeThreats__gt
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

### -AdComputerMemberContains

Free-text filter by Active Directory computer groups string (supports multiple values).
Example: "DC=sentinelone".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- adComputerMember__contains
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

### -AdComputerNameContains

Free-text filter by Active Directory computer name string (supports multiple values).
Example: "DC=sentinelone".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- adComputerName__contains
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

### -AdComputerQueryContains

Free-text filter by Active Directory computer name or its groups (supports multiple values).
Example: "DC=sentinelone,Windows".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- adComputerQuery__contains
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

### -AdQuery

An Active Directory query string.
Example: "CN=Managers,DC=sentinelone,DC=com".

```yaml
Type: System.String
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

### -AdQueryContains

Free-text filter by Active Directory string (supports multiple values).
Example: "DC=sentinelone".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- adQuery__contains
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

### -AdUserMemberContains

Free-text filter by Active Directory user groups string (supports multiple values).
Example: "DC=sentinelone".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- adUserMember__contains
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

### -AdUserNameContains

Free-text filter by Active Directory username string (supports multiple values).
Example: "DC=sentinelone".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- adUserName__contains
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

### -AdUserQueryContains

Free-text filter by Active Directory computer name or its groups (supports multiple values).
Example: "DC=sentinelone,John".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- adUserQuery__contains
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

### -AgentNamespaceContains

Free-text filter by agent namespace (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentNamespace__contains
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

### -AgentOperatingModeContains

Free-text filter by Agent Operating Mode (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentOperatingMode__contains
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

### -AgentOperatingModes

Agent operating mode in.
Example: "optimized".

Allowed values:
'optimized', 'standard'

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

### -AgentOperatingModesNin

Agent operating mode nin.
Example: "optimized".

Allowed values:
'optimized', 'standard'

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

### -AgentPodNameContains

Free-text filter by agent pod name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentPodName__contains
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

### -AgentVersionBetween

Version range for agent version (format: <from_version>-<to_version>, inclusive).
Example: "2.0.0.0-2.1.5.144".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentVersion__between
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

### -AgentVersionGt

Agents versions greater than given version.
Example: "2.5.1.1320".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentVersion__gt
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

### -AgentVersionGte

Agents versions greater than or equal to given version.
Example: "2.5.1.1320".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentVersion__gte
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

### -AgentVersionLt

Agents versions less than given version.
Example: "2.5.1.1320".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentVersion__lt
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

### -AgentVersionLte

Agents versions less than or equal to given version.
Example: "2.5.1.1320".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- agentVersion__lte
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

### -AgentVersions

Agent versions to include.
Example: "2.0.0.0,2.1.5.144".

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

### -AgentVersionsNin

Agent versions not to include.
Example: "2.0.0.0,2.1.5.144".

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

### -AppsVulnerabilityStatuses

Apps vulnerability status in.
Example: "patch_required".

Allowed values:
'patch_required', 'up_to_date', 'not_applicable'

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

### -AppsVulnerabilityStatusesNin

Apps vulnerability status nin.
Example: "patch_required".

Allowed values:
'patch_required', 'up_to_date', 'not_applicable'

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

### -AwsRoleContains

Free-text filter by aws role(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- awsRole__contains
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

### -AwsSecurityGroupsContains

Free-text filter by aws securityGroups(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- awsSecurityGroups__contains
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

### -AwsSubnetIdsContains

Free-text filter by aws subnet ids (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- awsSubnetIds__contains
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

### -AzureResourceGroupContains

Free-text filter by azure resource group(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- azureResourceGroup__contains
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

### -CloudAccountContains

Free-text filter by cloud account (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudAccount__contains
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

### -CloudImageContains

Free-text filter by cloud image (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudImage__contains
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

### -CloudInstanceIdContains

Free-text filter by cloud instance id(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudInstanceId__contains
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

### -CloudInstanceSizeContains

Free-text filter by cloud instance size(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudInstanceSize__contains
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

### -CloudLocationContains

Free-text filter by cloud location (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudLocation__contains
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

### -CloudNetworkContains

Free-text filter by cloud network (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudNetwork__contains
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

### -CloudProvider

Agents from which cloud provider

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

### -CloudProviderNin

Exclude Agents from these cloud provider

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

### -CloudTagsContains

Free-text filter by cloud tags (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cloudTags__contains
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

### -ClusterNameContains

Free-text filter by cluster name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- clusterName__contains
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

### -ComputerName

Computer name.
Example: "My Office Desktop".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -ComputerNameContains

Free-text filter by computer name (supports multiple values).
Example: "john-office,WIN".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- computerName__contains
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

### -ComputerNameLike

Match computer name partially (substring).
Example: "Lab1".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- computerName__like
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

### -ComputerNameOrUuidContains

Free-text filter by computer name or uuid (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- computerNameOrUuid__contains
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

### -ConsoleMigrationStatuses

Migration status in.
Example: "N/A".

Allowed values:
'N/A', 'Pending', 'Migrated', 'Failed'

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

### -ConsoleMigrationStatusesNin

Migration status nin.
Example: "N/A".

Allowed values:
'N/A', 'Pending', 'Migrated', 'Failed'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -ContainerizedWorkloadCounts

Containerized workload counts

```yaml
Type: System.Collections.Hashtable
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

### -CoreCountBetween

Possible number of CPU cores (inclusive).
Example: "2-8".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- coreCount__between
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

### -CoreCountGt

CPU cores (more than)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- coreCount__gt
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

### -CoreCountGte

CPU cores (more than or equal)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- coreCount__gte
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

### -CoreCountLt

CPU cores (less than)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- coreCount__lt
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

### -CoreCountLte

CPU cores (less than or equal)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- coreCount__lte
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
  Position: 3
  IsRequired: false
  ValueFromPipeline: false
  ValueFromPipelineByPropertyName: false
  ValueFromRemainingArguments: false
DontShow: false
AcceptedValues: []
HelpMessage: ''
```

### -CpuCountBetween

Possible number of CPU cores (inclusive).
Example: "2-8".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cpuCount__between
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

### -CpuCountGt

Number of CPUs (more than)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- cpuCount__gt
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

### -CpuCountGte

Number of CPUs (more than or equal)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- cpuCount__gte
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

### -CpuCountLt

Number of CPUs (less than)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- cpuCount__lt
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

### -CpuCountLte

Number of CPUs (less than or equal)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- cpuCount__lte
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

### -CpuIdContains

Free-text filter by CPU name (supports multiple values).
Example: "Intel,AMD".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- cpuId__contains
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

### -CreatedAtBetween

Date range for creation time (format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978890136-1514978650130".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__between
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

### -CreatedAtGt

Agents created after this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__gt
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

### -CreatedAtGte

Agents created after or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__gte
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

### -CreatedAtLt

Agents created before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__lt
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

### -CreatedAtLte

Agents created before or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- createdAt__lte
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

### -CsvFilterId

The ID of the CSV file to filter by.
Example: "225494730938493804".

```yaml
Type: System.String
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

### -Cursor

Cursor position returned by the last request.
Use to iterate over more than 1000 items.
Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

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

### -DecommissionedAtBetween

Date range for decommission time (format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978890136-1514978650130".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- decommissionedAt__between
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

### -DecommissionedAtGt

Agents decommissioned after this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- decommissionedAt__gt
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

### -DecommissionedAtGte

Agents decommissioned after or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- decommissionedAt__gte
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

### -DecommissionedAtLt

Agents decommissioned before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- decommissionedAt__lt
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

### -DecommissionedAtLte

Agents decommissioned before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- decommissionedAt__lte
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

### -Domains

Included network domains.
Example: "mybusiness.net,workgroup".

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

### -DomainsNin

Not included network domains.
Example: "mybusiness.net,workgroup".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -EcsClusterNameContains

Free-text filter by ECS cluster name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ecsClusterName__contains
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

### -EcsServiceArnContains

Free-text filter by ECS service arn

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ecsServiceArn__contains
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

### -EcsServiceNameContains

Free-text filter by ECS service name

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ecsServiceName__contains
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

### -EcsTaskArnContains

Free-text filter by ECS task arn

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ecsTaskArn__contains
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

### -EcsTaskAvailabilityZoneContains

Free-text filter by ECS task availability zone

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ecsTaskAvailabilityZone__contains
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

### -EcsTaskDefinitionArnContains

Free-text filter by ECS task definition arn

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ecsTaskDefinitionArn__contains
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

### -EcsTaskDefinitionFamilyContains

Free-text filter by ECS task definition family

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ecsTaskDefinitionFamily__contains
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

### -EcsTaskDefinitionRevisionContains

Free-text filter by ECS task definition revision

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ecsTaskDefinitionRevision__contains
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

### -EcsTypeContains

Free-text filter by ECS type

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ecsType__contains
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

### -EcsVersionContains

Free-text filter by ECS version

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- ecsVersion__contains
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

### -EncryptedApplications

Disk encryption status

```yaml
Type: System.Boolean[]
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

### -EntraIdContains

Free-text filter by Entra ID (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- entraId__contains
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

### -ExternalIdContains

Free-text filter by external ID (Customer ID).
Example: "Tag#1 - monitoring,Performance machine".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- externalId__contains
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

### -ExternalIpContains

Free-text filter by visible IP (supports multiple values).
Example: "205,127.0".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- externalIp__contains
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

### -FilteredGroupIds

List of Group IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

### -FilteredSiteIds

List of Site IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

### -FilterId

Include all Agents matching this saved filter.
Example: "225494730938493804".

```yaml
Type: System.String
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

### -FirewallEnabled

The agents supports Firewall Control and it is enabled for the agent's group

```yaml
Type: System.Boolean[]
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

### -GatewayIp

Gateway ip.
Example: "192.168.0.1".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -GcpServiceAccountContains

Free-text filter by gcp service account (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- gcpServiceAccount__contains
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

### -GroupIds

List of Group IDs to filter by.
Example: "225494730938493804,225494730938493915".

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

### -HasContainerizedWorkload

Indicates whether the agent protects containerized workload at the moment

```yaml
Type: System.Boolean[]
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

### -HasLocalConfiguration

Agent has a local configuration set

```yaml
Type: System.Boolean
DefaultValue: False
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

### -HasTags

Include only Agents that have any tags assigned if True, or none if False

```yaml
Type: System.Boolean
DefaultValue: False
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

### -Ids

Included Agent IDs.
Example: "225494730938493804,225494730938493915".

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

### -IdsNin

Excluded Agent IDs.
Example: "225494730938493804,225494730938493915".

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

### -Infected

Include only Agents with at least one active threat

```yaml
Type: System.Boolean
DefaultValue: False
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

### -InstallerTypes

Include only Agents installed with these package types.
Example: ".msi".

Allowed values:
'.msi', '.exe', '.deb', '.rpm', '.bsx', '.pkg', '.img', 'unknown', '.tar', '.zip', '.gz', '.xz'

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

### -InstallerTypesNin

Exclude Agents installed with these package types.
Example: ".msi".

Allowed values:
'.msi', '.exe', '.deb', '.rpm', '.bsx', '.pkg', '.img', 'unknown', '.tar', '.zip', '.gz', '.xz'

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

### -IsActive

Include only active Agents

```yaml
Type: System.Boolean[]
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

### -IsAdConnector

The agents that are ADConnectors if True, or not if False

```yaml
Type: System.Boolean[]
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

### -IsDecommissioned

Include active, decommissioned or both.
Example: "True,False".

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -IsEventSearchProxyEnabled

Include only Agents using event search proxy.
Accepts true, false, or none (for not reported).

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

### -IsHyperAutomate

The agents has Hyper Automate PNA enabled if True, or not if False

```yaml
Type: System.Boolean[]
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

### -IsMgmtProxyEnabled

Include only Agents using mgmt proxy.
Accepts true, false, or none (for not reported).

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

### -IsPendingUninstall

Include only Agents with pending uninstall requests

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -IsUninstalled

Include installed, uninstalled or both.
Example: "True,False".

```yaml
Type: System.Boolean[]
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

### -IsUpToDate

Include only Agents with updated software

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -K8sNodeLabelsContains

Free-text filter by K8s node labels (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sNodeLabels__contains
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

### -K8sNodeNameContains

Free-text filter by K8s node name (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sNodeName__contains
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

### -K8sTypeContains

Free-text filter by K8s type(supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sType__contains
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

### -K8sVersionContains

Free-text filter by K8s version (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- k8sVersion__contains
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

### -LastActiveDateBetween

Date range for last active date(format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978764288-1514978999999".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastActiveDate__between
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

### -LastActiveDateGt

Agents last active after this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastActiveDate__gt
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

### -LastActiveDateGte

Agents last active after or at this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastActiveDate__gte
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

### -LastActiveDateLt

Agents last active before this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastActiveDate__lt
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

### -LastActiveDateLte

Agents last active before or at this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastActiveDate__lte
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

### -LastLoggedInUserNameContains

Free-text filter by username (supports multiple values).
Example: "admin,johnd1".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastLoggedInUserName__contains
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

### -LastSuccessfulScanDateBetween

Date range for last successful full disk scan(format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978764288-1514978999999".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastSuccessfulScanDate__between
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

### -LastSuccessfulScanDateGt

Agents last successful full disk scan after this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastSuccessfulScanDate__gt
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

### -LastSuccessfulScanDateGte

Agents last successful full disk scan after or at this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastSuccessfulScanDate__gte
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

### -LastSuccessfulScanDateLt

Agents last successful full disk scan before this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastSuccessfulScanDate__lt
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

### -LastSuccessfulScanDateLte

Agents last successful full disk scan before or at this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- lastSuccessfulScanDate__lte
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

### -Limit

Limit number of returned items (1-1000).
Example: "10".

Default value: 10

```yaml
Type: System.Int64
DefaultValue: 0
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

### -LiveUpdateIdContains

Free-text filter by live update ID (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- liveUpdateId__contains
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

### -LocationEnabled

The agents supports Location Awareness and it is enabled for the agent's group

```yaml
Type: System.Boolean[]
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

### -LocationIds

Include only Agents reporting these locations.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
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

### -LocationIdsNin

Do not include only Agents reporting these locations.
Example: "225494730938493804,225494730938493915".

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

### -MachineTypes

Included machine types.
Example: "laptop,desktop".

Allowed values:
'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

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

### -MachineTypesNin

Not included machine types.
Example: "laptop,desktop".

Allowed values:
'unknown', 'desktop', 'laptop', 'server', 'kubernetes node', 'storage', 'kubernetes pod', 'ecs task', 'kubernetes helper'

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

### -MigrationStatus

Migration status.
Example: "N/A".

Allowed values:
'N/A', 'Pending', 'Migrated', 'Failed'

```yaml
Type: System.String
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

### -MissingPermissions

Included missing permissions.
Example: "user_action_needed_bluetooth_per,user_action_needed_fda_helper".

Allowed values:
'user_action_needed_fda', 'user_action_needed_rs_fda', 'user_action_needed_fda_helper', 'user_action_needed_fda_sentineld', 'user_action_needed_bluetooth_per', 'user_action_needed_network', 'user_action_needed_notifications'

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

### -MissingPermissionsNin

Excluded missing permissions.
Example: "user_action_needed_bluetooth_per,user_action_needed_fda_helper".

Allowed values:
'user_action_needed_fda', 'user_action_needed_rs_fda', 'user_action_needed_fda_helper', 'user_action_needed_fda_sentineld', 'user_action_needed_bluetooth_per', 'user_action_needed_network', 'user_action_needed_notifications'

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

### -MitigationMode

Agent mitigation mode policy.
Example: "detect".

Allowed values:
'detect', 'protect'

```yaml
Type: System.String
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

### -MitigationModeSuspicious

Mitigation mode policy for suspicious activity.
Example: "detect".

Allowed values:
'detect', 'protect'

```yaml
Type: System.String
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

### -NetworkInterfaceGatewayMacAddressContains

Free-text filter by Gateway MAC address (supports multiple values).
Example: "aa:0f,:41:".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- networkInterfaceGatewayMacAddress__contains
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

### -NetworkInterfaceInetContains

Free-text filter by local IP (supports multiple values).
Example: "192,10.0.0".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- networkInterfaceInet__contains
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

### -NetworkInterfacePhysicalContains

Free-text filter by MAC address (supports multiple values).
Example: "aa:0f,:41:".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- networkInterfacePhysical__contains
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

### -NetworkQuarantineEnabled

The agents supports Network Quarantine Control and its enabled for the agent's group

```yaml
Type: System.Boolean[]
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

### -NetworkStatuses

Included network statuses.
Example: "connected,connecting".

Allowed values:
'connected', 'disconnected', 'connecting', 'disconnecting'

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -NetworkStatusesNin

Included network statuses.
Example: "connected,connecting".

Allowed values:
'connected', 'disconnected', 'connecting', 'disconnecting'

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

### -OperationalStates

Agent operational state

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

### -OperationalStatesNin

Do not include these Agent operational states

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -OsArch

OS architecture.
Example: "32 bit".

Allowed values:
'32 bit', '64 bit', 'ARM64'

```yaml
Type: System.String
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

### -OsArches

OS architectures to include.
Example: "32 bit,64 bit".

Allowed values:
'32 bit', '64 bit', 'ARM64'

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

### -OsArchesNin

OS architectures not to include.
Example: "32 bit,64 bit".

Allowed values:
'32 bit', '64 bit', 'ARM64'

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

### -OsTypes

Included OS types.
Example: "windows_legacy".

Allowed values:
'windows_legacy', 'macos', 'linux', 'windows'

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

### -OsTypesNin

Not included OS types.
Example: "windows_legacy".

Allowed values:
'windows_legacy', 'macos', 'linux', 'windows'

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

### -OsVersionContains

Free-text filter by OS full name and version (supports multiple values).
Example: "Service Pack 1".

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

### -PacFileUsage

Include only Agents using PAC file for proxy configuration.
Accepts true, false, or none (for not reported).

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

### -ProxyMethod

Filter by proxy method: Auto, System, User, Custom, None, Not Reported.
Example: "Not Reported,None,Auto,System,User,Custom".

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

### -ProxyMethodNin

Exclude by proxy method: Auto, System, User, Custom, None, Not Reported.
Example: "Not Reported,None,Auto,System,User,Custom".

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

### -Query

A free-text search term, will match applicable attributes (sub-string match).
Note: Device's physical addresses will be matched if they start with the search term only (no match if they contain the term).
Example: "Linux".

```yaml
Type: System.String
DefaultValue: ''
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

### -RangerStatus

[DEPRECATED] Use rangerStatuses.
Example: "NotApplicable".

Allowed values:
'NotApplicable', 'Enabled', 'Disabled'

```yaml
Type: System.String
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

### -RangerStatuses

Status of Network Discovery.
Example: "NotApplicable".

Allowed values:
'NotApplicable', 'Enabled', 'Disabled'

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

### -RangerStatusesNin

Do not include these Network Scanner Statuses.
Example: "NotApplicable".

Allowed values:
'NotApplicable', 'Enabled', 'Disabled'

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

### -RangerVersions

Network Scanner versions to include.
Example: "2.0.0.0,2.1.5.144".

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

### -RangerVersionsNin

Network Scanner versions not to include.
Example: "2.0.0.0,2.1.5.144".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -RegisteredAtBetween

Date range for first registration time (format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978764288-1514978999999".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- registeredAt__between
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

### -RegisteredAtGt

Agents registered after this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- registeredAt__gt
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

### -RegisteredAtGte

Agents registered after or at this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- registeredAt__gte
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

### -RegisteredAtLt

Agents registered before this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- registeredAt__lt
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

### -RegisteredAtLte

Agents registered before or at this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- registeredAt__lte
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

### -RemoteOpsForensicsSupported

Include only agents that has Remote Ops Forensicsfeature supported

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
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

### -RemoteProfilingStates

Agent remote profiling state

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

### -RemoteProfilingStatesNin

Do not include these Agent remote profiling states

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

### -RsoLevel

Supported Remote Script Orchestration level.
Example: "none".

Allowed values:
'none', 'pro', 'ars'

```yaml
Type: System.String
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

### -RsoLevels

A list of included rso_levels.
Example: "pro,ars".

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

### -ScanStatus

Scan status.
Example: "none".

Allowed values:
'none', 'started', 'aborted', 'finished'

```yaml
Type: System.String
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

### -ScanStatuses

Included scan statuses.
Example: "started,aborted".

Allowed values:
'none', 'started', 'aborted', 'finished'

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

### -ScanStatusesNin

Not included scan statuses.
Example: "started,aborted".

Allowed values:
'none', 'started', 'aborted', 'finished'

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

### -SerialNumberContains

Free-text filter by Serial Number (supports multiple values)

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- serialNumber__contains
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

### -SiteIds

List of Site IDs to filter by.
Example: "225494730938493804,225494730938493915".

```yaml
Type: System.String[]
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

### -Skip

Skip first number of items (0-1000).
To iterate over more than 1000 items, use "cursor".
Example: "150".

```yaml
Type: System.Int64
DefaultValue: 0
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

### -SkipCount

If true, total number of items will not be calculated, which speeds up execution time.

```yaml
Type: System.Boolean
DefaultValue: False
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

### -SortBy

The column to sort the results by.
Example: "id".

Allowed values: 90 values are accepted, use tab completion to view them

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

### -SortOrder

Sort direction.
Example: "asc".

Allowed values:
'asc', 'desc'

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

### -StorageTypes

Included storage types.
Example: "NetApp,Dell,S3".

```yaml
Type: System.String[]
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

### -StorageTypesNin

Excluded storage types.
Example: "NetApp,Dell,S3".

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

### -TagsData

Filter agents by their assigned tags.
Given in form of a JSON where each key represents a tag key, and each value represents a list of string values to filter by.
To filter by unassigned tag values, use __nin suffix in the tag key.
Example: "{"key1": ["value1_1", "value1_2"], "key2__nin": ["value2"]}".

```yaml
Type: System.String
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

### -ThreatContentHash

Include only Agents that have at least one threat with this content hash.
Example: "cf23df2207d99a74fbe169e3eba035e633b65d94".

```yaml
Type: System.String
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

### -ThreatCreatedAtBetween

Agents with threats reported in a date range (format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978764288-1514978999999".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- threatCreatedAt__between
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

### -ThreatCreatedAtGt

Agents with threats reported after this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- threatCreatedAt__gt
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

### -ThreatCreatedAtGte

Agents with threats reported after or at this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- threatCreatedAt__gte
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

### -ThreatCreatedAtLt

Agents with threats reported before this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- threatCreatedAt__lt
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

### -ThreatCreatedAtLte

Agents with threats reported before or at this time.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- threatCreatedAt__lte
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

### -ThreatHidden

Include only Agents with at least one hidden threat

```yaml
Type: System.Boolean
DefaultValue: False
SupportsWildcards: false
Aliases: []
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

### -ThreatMitigationStatus

Include only Agents that have threats with this mitigation status.
Example: "mitigated".

Allowed values:
'mitigated', 'blocked', 'active', 'suspicious', 'pending', 'suspicious_resolved'

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -ThreatRebootRequired

Has at least one threat with at least one mitigation action pending reboot to succeed

```yaml
Type: System.Boolean[]
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -ThreatResolved

Include only Agents with at least one resolved threat

```yaml
Type: System.Boolean
DefaultValue: False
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

### -TotalMemoryBetween

Total memory range (GB, inclusive).
Example: "4-8".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- totalMemory__between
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

### -TotalMemoryGt

Memory size (MB, more than)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- totalMemory__gt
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

### -TotalMemoryGte

Memory size (MB, more than or equal)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- totalMemory__gte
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

### -TotalMemoryLt

Memory size (MB, less than)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- totalMemory__lt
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

### -TotalMemoryLte

Memory size (MB, less than or equal)

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- totalMemory__lte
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

### -UpdatedAtBetween

Date range for update time (format: <from_timestamp>-<to_timestamp>, inclusive).
Example: "1514978890136-1514978650130".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__between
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

### -UpdatedAtGt

Agents updated after this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__gt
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

### -UpdatedAtGte

Agents updated after or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__gte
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

### -UpdatedAtLt

Agents updated before this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__lt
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

### -UpdatedAtLte

Agents updated before or at this timestamp.
Example: "2018-02-27T04:49:26.257525Z".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases:
- updatedAt__lte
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

### -UserActionsNeeded

Included pending user actions.
Example: "reboot_needed,upgrade_needed".

Allowed values:
'none', 'user_action_needed', 'reboot_needed', 'upgrade_needed', 'incompatible_os', 'unprotected', 'rebootless_without_dynamic_detection', 'extended_exclusions_partially_accepted', 'reboot_required', 'pending_deprecation', 'ne_not_running', 'ne_cf_not_active', 'pending_performance_insights', 'prompt_security_certificate_missing', 'prompt_security_certificate_expired', 'reboot_category', 'missing_permissions_category', 'agent_suppressed_category', 'incompatible_os_category', 'unprotected_category', 'partial_functionality', 'performance_insights'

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

### -UserActionsNeededNin

Excluded pending user actions.
Example: "reboot_needed,upgrade_needed".

Allowed values:
'none', 'user_action_needed', 'reboot_needed', 'upgrade_needed', 'incompatible_os', 'unprotected', 'rebootless_without_dynamic_detection', 'extended_exclusions_partially_accepted', 'reboot_required', 'pending_deprecation', 'ne_not_running', 'ne_cf_not_active', 'pending_performance_insights', 'prompt_security_certificate_missing', 'prompt_security_certificate_expired', 'reboot_category', 'missing_permissions_category', 'agent_suppressed_category', 'incompatible_os_category', 'unprotected_category', 'partial_functionality', 'performance_insights'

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

### -Uuid

Agent's universally unique identifier.
Example: "ff819e70af13be381993075eb0ce5f2f6de05be2".

```yaml
Type: System.String
DefaultValue: ''
SupportsWildcards: false
Aliases: []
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

### -UuidContains

Free-text filter by Agent UUID (supports multiple values).
Example: "e92-01928,b055".

```yaml
Type: System.String[]
DefaultValue: ''
SupportsWildcards: false
Aliases:
- uuid__contains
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

### -Uuids

A list of included UUIDs.
Example: "ff819e70af13be381993075eb0ce5f2f6de05b11,ff819e70af13be381993075eb0ce5f2f6de05c22".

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

### -WindowsOsRevisionGte

Agents os revision than or equal to given version

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- windowsOsRevision__gte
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

### -WindowsOsRevisionLte

Agents os revision lower than or equal to given version

```yaml
Type: System.Int64
DefaultValue: 0
SupportsWildcards: false
Aliases:
- windowsOsRevision__lte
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

### CommonParameters

This cmdlet supports the common parameters: -Debug, -ErrorAction, -ErrorVariable,
-InformationAction, -InformationVariable, -OutBuffer, -OutVariable, -PipelineVariable,
-ProgressAction, -Verbose, -WarningAction, and -WarningVariable. For more information, see
[about_CommonParameters](https://go.microsoft.com/fwlink/?LinkID=113216).

## INPUTS

## OUTPUTS

## NOTES

Endpoint : GET /web/api/v2.1/agents
Required permissions : Endpoints.view


## RELATED LINKS

- [](https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgents.html)

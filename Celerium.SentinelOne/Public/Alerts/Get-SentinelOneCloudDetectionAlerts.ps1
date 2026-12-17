function Get-SentinelOneCloudDetectionAlerts {
<#
    .SYNOPSIS
        Get alerts

    .DESCRIPTION
        The Get-SentinelOneCloudDetectionAlerts cmdlet invokes the GET method of the /web/api/v2.1/cloud-detection/alerts endpoint (Get alerts)

        Get a list of alerts for a given scope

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

        Allowed values: 68 values are accepted, use tab completion to view them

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

    .PARAMETER Ids
        A list of Alert IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER Scopes
        Filter results by scope. Example: "site".

        Allowed values:
        'site', 'account', 'group', 'global'

    .PARAMETER CreatedAtLt
        Created at lesser than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Created at greater than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Created at lesser or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Created at greater or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ReportedAtLt
        Reported at lesser than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ReportedAtGt
        Reported at greater than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ReportedAtLte
        Reported at lesser or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ReportedAtGte
        Reported at greater or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER IncidentStatus
        Filter threats by a incident status. Example: "IN_PROGRESS".

        Allowed values:
        'UNRESOLVED', 'IN_PROGRESS', 'RESOLVED'

    .PARAMETER Severity
        Severity. Example: "Low".

        Allowed values:
        'Info', 'Low', 'Medium', 'High', 'Critical'

    .PARAMETER OrigAgentOsRevisionContains
        Free-text filter by agent OS revision. Example: "win7".

    .PARAMETER OrigAgentVersionContains
        Free-text filter by agent OS version. Example: "7.11".

    .PARAMETER OrigAgentUuidContains
        Free-text filter by agent UUID. Example: "win7".

    .PARAMETER OrigAgentNameContains
        Free-text filter by agent name. Example: "ilia".

    .PARAMETER SourceProcessNameContains
        Free-text filter by source process name. Example: "proc1.exe".

    .PARAMETER RuleNameContains
        Free-text filter by rule name. Example: "rule1".

    .PARAMETER SourceProcessStorylineContains
        Free-text filter by source storyline. Example: "rule1".

    .PARAMETER SourceProcessStorylineEquals
        Filter by exact source storyline. Example: "3F2504E0-4F89-41D3-9A0C-0305E82C3301".

    .PARAMETER SourceProcessCommandlineContains
        Free-text filter by source commandline. Example: "rule1".

    .PARAMETER SourceProcessFileHashSha1Contains
        Free-text filter by source sha1. Example: "rule1".

    .PARAMETER SourceProcessFileHashSha256Contains
        Free-text filter by source sha255. Example: "rule1".

    .PARAMETER SourceProcessFileHashMd5Contains
        Free-text filter by source md5. Example: "rule1".

    .PARAMETER SourceProcessFilePathContains
        Free-text filter by source file path. Example: "rule1".

    .PARAMETER K8sClusterContains
        Free-text filter by the endpoint Kubernetes cluster name (supports multiple values)

    .PARAMETER K8sNodeContains
        Free-text filter by the endpoint Kubernetes node name (supports multiple values)

    .PARAMETER K8sNamespaceNameContains
        Free-text filter by the endpoint Kubernetes namespace name (supports multiple values)

    .PARAMETER K8sNamespaceLabelsContains
        Free-text filter by the endpoint Kubernetes namespace labels (supports multiple values)

    .PARAMETER K8sControllerNameContains
        Free-text filter by the endpoint Kubernetes controller name (supports multiple values)

    .PARAMETER K8sControllerLabelsContains
        Free-text filter by the endpoint Kubernetes controller labels (supports multiple values)

    .PARAMETER K8sPodContains
        Free-text filter by the endpoint Kubernetes pod name (supports multiple values)

    .PARAMETER K8sPodLabelsContains
        Free-text filter by the endpoint Kubernetes pod labels (supports multiple values)

    .PARAMETER ContainerNameContains
        Free-text filter by the endpoint container name (supports multiple values)

    .PARAMETER ContainerImageNameContains
        Free-text filter by the endpoint container image name (supports multiple values)

    .PARAMETER ContainerLabelsContains
        Free-text filter by the endpoint container labels (supports multiple values)

    .PARAMETER Query
        Full text search for all fields

    .PARAMETER AnalystVerdict
        Filter threats by a analyst verdict. Example: "TRUE_POSITIVE".

        Allowed values:
        'UNDEFINED', 'TRUE_POSITIVE', 'FALSE_POSITIVE', 'SUSPICIOUS'

    .PARAMETER MachineType
        agent machine type

    .PARAMETER OsType
        Included OS types

        Allowed values:
        'linux', 'windows', 'macos', 'windows_legacy'

    .PARAMETER DisablePagination
        If true, all rules for requested scope will be returned

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCloudDetectionAlerts

        Returns the result of the /web/api/v2.1/cloud-detection/alerts endpoint

    .EXAMPLE
        Get-SentinelOneCloudDetectionAlerts -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/cloud-detection/alerts endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneCloudDetectionAlerts -AllResults

        Returns every item from the /web/api/v2.1/cloud-detection/alerts endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/cloud-detection/alerts
        Required permissions : Custom Alerts.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Alerts/Get-SentinelOneCloudDetectionAlerts.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CloudDetectionAlerts')]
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
        [ValidateSet('id', 'machineType', 'osName', 'incidentStatus', 'analystVerdict', 'severity', 'agentDetectionInfoMachineType', 'agentDetectionInfoName', 'agentDetectionInfoOsFamily', 'agentDetectionInfoOsName', 'agentDetectionInfoOsRevision', 'agentDetectionInfoSiteId', 'agentDetectionInfoUuid', 'agentDetectionInfoVersion', 'alertInfoAlertId', 'alertInfoAnalystVerdict', 'alertInfoCreatedAt', 'alertInfoDvEventId', 'alertInfoEventType', 'alertInfoHitType', 'alertInfoIncidentStatus', 'alertInfoReportedAt', 'alertInfoSource', 'containerInfoId', 'containerInfoImage', 'containerInfoLabels', 'containerInfoName', 'kubernetesInfoCluster', 'kubernetesInfoControllerKind', 'kubernetesInfoControllerLabels', 'kubernetesInfoControllerName', 'kubernetesInfoNamespace', 'kubernetesInfoNamespaceLabels', 'kubernetesInfoNode', 'kubernetesInfoPod', 'kubernetesInfoPodLabels', 'ruleInfoDescription', 'ruleInfoId', 'ruleInfoName', 'ruleInfoScopeLevel', 'ruleInfoSeverity', 'ruleInfoTreatAsThreat', 'sourceParentProcessInfoCommandline', 'sourceParentProcessInfoFileHashMd5', 'sourceParentProcessInfoFileHashSha1', 'sourceParentProcessInfoFileHashSha256', 'sourceParentProcessInfoFilePath', 'sourceParentProcessInfoFileSignerIdentity', 'sourceParentProcessInfoName', 'sourceParentProcessInfoPid', 'sourceParentProcessInfoPidStarttime', 'sourceParentProcessInfoStoryline', 'sourceParentProcessInfoIntegrityLevel', 'sourceParentProcessInfoSubsystem', 'sourceParentProcessInfoUser', 'sourceProcessInfoCommandline', 'sourceProcessInfoFileHashMd5', 'sourceProcessInfoFileHashSha1', 'sourceProcessInfoFileHashSha256', 'sourceProcessInfoFilePath', 'sourceProcessInfoFileSignerIdentity', 'sourceProcessInfoName', 'sourceProcessInfoPid', 'sourceProcessInfoPidStarttime', 'sourceProcessInfoStoryline', 'sourceProcessInfoIntegrityLevel', 'sourceProcessInfoSubsystem', 'sourceProcessInfoUser')]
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
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [ValidateSet('site', 'account', 'group', 'global')]
        [string[]]$Scopes,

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
        [Alias('reportedAt__lt')]
        [string]$ReportedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('reportedAt__gt')]
        [string]$ReportedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('reportedAt__lte')]
        [string]$ReportedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('reportedAt__gte')]
        [string]$ReportedAtGte,

        [Parameter(Mandatory = $false)]
        [ValidateSet('UNRESOLVED', 'IN_PROGRESS', 'RESOLVED')]
        [string[]]$IncidentStatus,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Info', 'Low', 'Medium', 'High', 'Critical')]
        [string[]]$Severity,

        [Parameter(Mandatory = $false)]
        [Alias('origAgentOsRevision__contains')]
        [string[]]$OrigAgentOsRevisionContains,

        [Parameter(Mandatory = $false)]
        [Alias('origAgentVersion__contains')]
        [string[]]$OrigAgentVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('origAgentUuid__contains')]
        [string[]]$OrigAgentUuidContains,

        [Parameter(Mandatory = $false)]
        [Alias('origAgentName__contains')]
        [string[]]$OrigAgentNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('sourceProcessName__contains')]
        [string[]]$SourceProcessNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('ruleName__contains')]
        [string[]]$RuleNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('sourceProcessStoryline__contains')]
        [string[]]$SourceProcessStorylineContains,

        [Parameter(Mandatory = $false)]
        [Alias('sourceProcessStoryline__equals')]
        [string]$SourceProcessStorylineEquals,

        [Parameter(Mandatory = $false)]
        [Alias('sourceProcessCommandline__contains')]
        [string[]]$SourceProcessCommandlineContains,

        [Parameter(Mandatory = $false)]
        [Alias('sourceProcessFileHashSha1__contains')]
        [string[]]$SourceProcessFileHashSha1Contains,

        [Parameter(Mandatory = $false)]
        [Alias('sourceProcessFileHashSha256__contains')]
        [string[]]$SourceProcessFileHashSha256Contains,

        [Parameter(Mandatory = $false)]
        [Alias('sourceProcessFileHashMd5__contains')]
        [string[]]$SourceProcessFileHashMd5Contains,

        [Parameter(Mandatory = $false)]
        [Alias('sourceProcessFilePath__contains')]
        [string[]]$SourceProcessFilePathContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sCluster__contains')]
        [string[]]$K8sClusterContains,

        [Parameter(Mandatory = $false)]
        [Alias('k8sNode__contains')]
        [string[]]$K8sNodeContains,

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
        [Alias('k8sPod__contains')]
        [string[]]$K8sPodContains,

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
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('UNDEFINED', 'TRUE_POSITIVE', 'FALSE_POSITIVE', 'SUSPICIOUS')]
        [string[]]$AnalystVerdict,

        [Parameter(Mandatory = $false)]
        [string[]]$MachineType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('linux', 'windows', 'macos', 'windows_legacy')]
        [string[]]$OsType,

        [Parameter(Mandatory = $false)]
        [bool]$DisablePagination,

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

        $ResourceUri = "/web/api/v2.1/cloud-detection/alerts"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGte' = 'createdAt__gte'; 'ReportedAtLt' = 'reportedAt__lt'; 'ReportedAtGt' = 'reportedAt__gt'; 'ReportedAtLte' = 'reportedAt__lte'; 'ReportedAtGte' = 'reportedAt__gte'; 'OrigAgentOsRevisionContains' = 'origAgentOsRevision__contains'; 'OrigAgentVersionContains' = 'origAgentVersion__contains'; 'OrigAgentUuidContains' = 'origAgentUuid__contains'; 'OrigAgentNameContains' = 'origAgentName__contains'; 'SourceProcessNameContains' = 'sourceProcessName__contains'; 'RuleNameContains' = 'ruleName__contains'; 'SourceProcessStorylineContains' = 'sourceProcessStoryline__contains'; 'SourceProcessStorylineEquals' = 'sourceProcessStoryline__equals'; 'SourceProcessCommandlineContains' = 'sourceProcessCommandline__contains'; 'SourceProcessFileHashSha1Contains' = 'sourceProcessFileHashSha1__contains'; 'SourceProcessFileHashSha256Contains' = 'sourceProcessFileHashSha256__contains'; 'SourceProcessFileHashMd5Contains' = 'sourceProcessFileHashMd5__contains'; 'SourceProcessFilePathContains' = 'sourceProcessFilePath__contains'; 'K8sClusterContains' = 'k8sCluster__contains'; 'K8sNodeContains' = 'k8sNode__contains'; 'K8sNamespaceNameContains' = 'k8sNamespaceName__contains'; 'K8sNamespaceLabelsContains' = 'k8sNamespaceLabels__contains'; 'K8sControllerNameContains' = 'k8sControllerName__contains'; 'K8sControllerLabelsContains' = 'k8sControllerLabels__contains'; 'K8sPodContains' = 'k8sPod__contains'; 'K8sPodLabelsContains' = 'k8sPodLabels__contains'; 'ContainerNameContains' = 'containerName__contains'; 'ContainerImageNameContains' = 'containerImageName__contains'; 'ContainerLabelsContains' = 'containerLabels__contains' }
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

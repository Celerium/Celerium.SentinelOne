function Get-SentinelOneLogCollectionRulesExportByAgentType {
<#
    .SYNOPSIS
        Export log collection rules

    .DESCRIPTION
        The Get-SentinelOneLogCollectionRulesExportByAgentType cmdlet invokes the GET method of the /web/api/v2.1/log-collection/rules/export/{agent_type} endpoint (Export log collection rules)

        Get a CSV file with all log collection rules according to the passed filters

    .PARAMETER AgentType
        Agent type

    .PARAMETER AccountIds
        List of account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER Ids
        List of IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Scope
        Scope. Example: "group".

        Allowed values:
        'group', 'site', 'account', 'tenant'

    .PARAMETER Scopes
        List of scopes to filter by. Example: "group".

        Allowed values:
        'group', 'site', 'account', 'tenant'

    .PARAMETER Name
        Name

    .PARAMETER Names
        List of names to filter by.

    .PARAMETER NameContains
        Free-text filter by rule name (supports multiple)

    .PARAMETER AgentTypeFilter
        Agent type. Example: "windows".

        Allowed values:
        'windows', 'linux', 'macos', 'k8s', 'k8sAndContainers'

    .PARAMETER AgentTypes
        List of agent types to filter by. Example: "windows".

        Allowed values:
        'windows', 'linux', 'macos', 'k8s', 'k8sAndContainers'

    .PARAMETER ConfigurationType
        Configuration type. Example: "collectionPath".

        Allowed values:
        'collectionPath', 'predicate'

    .PARAMETER ConfigurationTypes
        List of configuration types to filter by. Example: "collectionPath".

        Allowed values:
        'collectionPath', 'predicate'

    .PARAMETER CollectionType
        Collection type. Example: "applicationLog".

        Allowed values:
        'applicationLog', 'flatFileLog', 'unifiedLogging', 'windowsEventLog'

    .PARAMETER CollectionTypes
        List of collection types to filter by. Example: "applicationLog".

        Allowed values:
        'applicationLog', 'flatFileLog', 'unifiedLogging', 'windowsEventLog'

    .PARAMETER State
        State

    .PARAMETER Enabled
        Include enabled, disabled or both. Example: "True,False".

    .PARAMETER DescriptionContains
        Free-text filter by rule description (supports multiple)

    .PARAMETER CollectionPath
        Collection path

    .PARAMETER CollectionPaths
        List of collection paths to filter by.

    .PARAMETER CollectionPathContains
        Free-text filter by rule collection path (supports multiple)

    .PARAMETER CollectionTags
        Exact match filter by collection tags (supports multiple)

    .PARAMETER CollectionTagsContains
        Free-text filter by rule collection tags (supports multiple)

    .PARAMETER ExcludedTags
        Exact match filter by excluded tags (supports multiple)

    .PARAMETER ExcludedTagsContains
        Free-text filter by rule exclued tags (supports multiple)

    .PARAMETER ExcludedLogsContains
        Free-text filter by rule exclued logs (supports multiple)

    .PARAMETER ParserContains
        Free-text filter by rule parser (supports multiple)

    .PARAMETER CreatedByContains
        Free-text filter by rule author (supports multiple)

    .PARAMETER UpdatedByContains
        Free-text filter by rule last updater (supports multiple)

    .PARAMETER ScopePath
        Scope path

    .PARAMETER ScopePaths
        List of scope paths to filter by.

    .PARAMETER ScopePathContains
        Free-text filter by scope path (supports multiple)

    .PARAMETER CreatedAtBetween
        Date range for creation time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER UpdatedAtBetween
        Date range for last update time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER ExcludedIds
        List of IDs to exclude. Example: "225494730938493804,225494730938493915".

    .PARAMETER LogPrefixContains
        Free-text filter by rule parser (supports multiple)

    .PARAMETER CollectionPathOrChannel
        Collection path or channel

    .PARAMETER CollectionPathsOrChannel
        List of collection paths to filter by.

    .PARAMETER CollectionPathOrChannelContains
        Free-text filter by rule collection path or channel (supports multiple)

    .PARAMETER EventIds
        Exact match filter by event Ids (supports multiple)

    .PARAMETER EventIdsContains
        Free-text filter by rule eventIds (supports multiple)

    .PARAMETER WelExcludedIdsContains
        Free-text filter by rule exclued ids (supports multiple)

    .PARAMETER IncludeParents
        Return rules from parent scope levels

        Default value: False

    .PARAMETER IncludeChildren
        Return filters from children scope levels

        Default value: False

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneLogCollectionRulesExportByAgentType -AgentType 'Example'

        Returns the result of the /web/api/v2.1/log-collection/rules/export/{agent_type} endpoint

    .EXAMPLE
        Get-SentinelOneLogCollectionRulesExportByAgentType -AgentType 'Example' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/log-collection/rules/export/{agent_type} endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/log-collection/rules/export/{agent_type}
        Required permissions : Log Collection Rules.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Get-SentinelOneLogCollectionRulesExportByAgentType.html
#>

    [CmdletBinding()]
    [Alias('Get-S1LogCollectionRulesExportByAgentType')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('agent_type')]
        [ValidateNotNullOrEmpty()]
        [string]$AgentType,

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
        [ValidateSet('group', 'site', 'account', 'tenant')]
        [string]$Scope,

        [Parameter(Mandatory = $false)]
        [ValidateSet('group', 'site', 'account', 'tenant')]
        [string[]]$Scopes,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string[]]$Names,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows', 'linux', 'macos', 'k8s', 'k8sAndContainers')]
        [string]$AgentTypeFilter,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows', 'linux', 'macos', 'k8s', 'k8sAndContainers')]
        [string[]]$AgentTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('collectionPath', 'predicate')]
        [string]$ConfigurationType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('collectionPath', 'predicate')]
        [string[]]$ConfigurationTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('applicationLog', 'flatFileLog', 'unifiedLogging', 'windowsEventLog')]
        [string]$CollectionType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('applicationLog', 'flatFileLog', 'unifiedLogging', 'windowsEventLog')]
        [string[]]$CollectionTypes,

        [Parameter(Mandatory = $false)]
        [bool]$State,

        [Parameter(Mandatory = $false)]
        [bool[]]$Enabled,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [string]$CollectionPath,

        [Parameter(Mandatory = $false)]
        [string[]]$CollectionPaths,

        [Parameter(Mandatory = $false)]
        [Alias('collectionPath__contains')]
        [string[]]$CollectionPathContains,

        [Parameter(Mandatory = $false)]
        [string[]]$CollectionTags,

        [Parameter(Mandatory = $false)]
        [Alias('collectionTags__contains')]
        [string[]]$CollectionTagsContains,

        [Parameter(Mandatory = $false)]
        [string[]]$ExcludedTags,

        [Parameter(Mandatory = $false)]
        [Alias('excludedTags__contains')]
        [string[]]$ExcludedTagsContains,

        [Parameter(Mandatory = $false)]
        [Alias('excludedLogs__contains')]
        [string[]]$ExcludedLogsContains,

        [Parameter(Mandatory = $false)]
        [Alias('parser__contains')]
        [string[]]$ParserContains,

        [Parameter(Mandatory = $false)]
        [Alias('createdBy__contains')]
        [string[]]$CreatedByContains,

        [Parameter(Mandatory = $false)]
        [Alias('updatedBy__contains')]
        [string[]]$UpdatedByContains,

        [Parameter(Mandatory = $false)]
        [string]$ScopePath,

        [Parameter(Mandatory = $false)]
        [string[]]$ScopePaths,

        [Parameter(Mandatory = $false)]
        [Alias('scopePath__contains')]
        [string[]]$ScopePathContains,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__between')]
        [string]$UpdatedAtBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$ExcludedIds,

        [Parameter(Mandatory = $false)]
        [Alias('logPrefix__contains')]
        [string[]]$LogPrefixContains,

        [Parameter(Mandatory = $false)]
        [string]$CollectionPathOrChannel,

        [Parameter(Mandatory = $false)]
        [string[]]$CollectionPathsOrChannel,

        [Parameter(Mandatory = $false)]
        [Alias('collectionPathOrChannel__contains')]
        [string[]]$CollectionPathOrChannelContains,

        [Parameter(Mandatory = $false)]
        [string[]]$EventIds,

        [Parameter(Mandatory = $false)]
        [Alias('eventIds__contains')]
        [string[]]$EventIdsContains,

        [Parameter(Mandatory = $false)]
        [Alias('welExcludedIds__contains')]
        [string[]]$WelExcludedIdsContains,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeParents,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeChildren,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/log-collection/rules/export/$([System.Uri]::EscapeDataString($AgentType))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'AgentType' -NameMap @{ 'NameContains' = 'name__contains'; 'AgentTypeFilter' = 'agentType'; 'DescriptionContains' = 'description__contains'; 'CollectionPathContains' = 'collectionPath__contains'; 'CollectionTagsContains' = 'collectionTags__contains'; 'ExcludedTagsContains' = 'excludedTags__contains'; 'ExcludedLogsContains' = 'excludedLogs__contains'; 'ParserContains' = 'parser__contains'; 'CreatedByContains' = 'createdBy__contains'; 'UpdatedByContains' = 'updatedBy__contains'; 'ScopePathContains' = 'scopePath__contains'; 'CreatedAtBetween' = 'createdAt__between'; 'UpdatedAtBetween' = 'updatedAt__between'; 'LogPrefixContains' = 'logPrefix__contains'; 'CollectionPathOrChannelContains' = 'collectionPathOrChannel__contains'; 'EventIdsContains' = 'eventIds__contains'; 'WelExcludedIdsContains' = 'welExcludedIds__contains' }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

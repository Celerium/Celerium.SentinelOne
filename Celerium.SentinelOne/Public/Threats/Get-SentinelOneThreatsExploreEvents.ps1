function Get-SentinelOneThreatsExploreEvents {
<#
    .SYNOPSIS
        Get Events

    .DESCRIPTION
        The Get-SentinelOneThreatsExploreEvents cmdlet invokes the GET method of the /web/api/v2.1/threats/{threat_id}/explore/events endpoint (Get Events)

        Get all threat events.

    .PARAMETER ThreatId
        Threat ID. Example: "225494730938493804".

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
        'id', 'createdAt', 'eventType', 'fileSize', 'fileType', 'registryPath', 'registryId', 'registryClassification', 'pid', 'processName'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER EventTypes
        Filter events by type. Example: "events".

        Allowed values:
        'events', 'file', 'ip', 'url', 'dns', 'process', 'registry', 'scheduled_task', 'logins', 'indicators', 'module', 'ai_agent'

    .PARAMETER EventSubTypes
        Filter events by sub-type. Example: "PROCESSCREATION".

        Allowed values: 40 values are accepted, use tab completion to view them

    .PARAMETER EventId
        Filter by a specific process key and its children

    .PARAMETER ProcessNameLike
        Filter by process name (substring)

    .PARAMETER AiSessionId
        Filter AI agent events by session ID

    .PARAMETER AiPromptId
        Filter AI agent events by prompt ID (also includes its session and its loaded skills)

    .PARAMETER AiToolCallId
        Filter AI agent events by tool call ID (also includes its prompt)

    .PARAMETER AiToolName
        Filter AI agent events by tool name

    .PARAMETER AiVerdict
        Filter AI agent events by verdict

    .PARAMETER AiSkillIds
        Filter AI agent events by skill ID, comma-separated (also includes their session)

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneThreatsExploreEvents -ThreatId '1234567890'

        Returns the result of the /web/api/v2.1/threats/{threat_id}/explore/events endpoint

    .EXAMPLE
        Get-SentinelOneThreatsExploreEvents -ThreatId '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/threats/{threat_id}/explore/events endpoint limited to the defined number of items

    .EXAMPLE
        Get-SentinelOneThreatsExploreEvents -ThreatId '1234567890' -AllResults

        Returns every item from the /web/api/v2.1/threats/{threat_id}/explore/events endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/threats/{threat_id}/explore/events
        Required permissions : Threats.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreatsExploreEvents.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ThreatsExploreEvents')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'threat_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ThreatId,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000000)]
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
        [ValidateSet('id', 'createdAt', 'eventType', 'fileSize', 'fileType', 'registryPath', 'registryId', 'registryClassification', 'pid', 'processName')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [ValidateSet('events', 'file', 'ip', 'url', 'dns', 'process', 'registry', 'scheduled_task', 'logins', 'indicators', 'module', 'ai_agent')]
        [string[]]$EventTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('PROCESSCREATION', 'PROCESSTERMINATION', 'PROCESSMODIFICATION', 'TCPV4', 'TCPV6', 'TCPV4LISTEN', 'TCPV6LISTEN', 'FILEMODIFICATION', 'FILESCAN', 'FILECREATION', 'FILEDELETION', 'FILERENAME', 'LOGIN', 'LOGOUT', 'HTTP', 'DNS', 'SCHEDTASKREGISTER', 'SCHEDTASKSTART', 'SCHEDTASKUPDATE', 'SCHEDTASKTRIGGER', 'SCHEDTASKDELETE', 'REGKEYCREATE', 'REGKEYRENAME', 'REGKEYDELETE', 'REGKEYEXPORT', 'REGKEYSECURITYCHANGED', 'REGKEYIMPORT', 'REGVALUEMODIFIED', 'REGVALUECREATE', 'REGISTRYACTION', 'BEHAVIORALINDICATORS', 'MODULE', 'AIAGENTSESSIONSTART', 'AIAGENTSESSIONEND', 'AIAGENTPROMPTSUBMIT', 'AIAGENTPROMPTCOMPLETE', 'AIAGENTTOOLCALLINVOKE', 'AIAGENTTOOLCALLCOMPLETE', 'AIAGENTSKILLLOADED', 'AIAGENTTOOLCREATEDPROCESS')]
        [string[]]$EventSubTypes,

        [Parameter(Mandatory = $false)]
        [string]$EventId,

        [Parameter(Mandatory = $false)]
        [Alias('processName__like')]
        [string]$ProcessNameLike,

        [Parameter(Mandatory = $false)]
        [string]$AiSessionId,

        [Parameter(Mandatory = $false)]
        [string]$AiPromptId,

        [Parameter(Mandatory = $false)]
        [string]$AiToolCallId,

        [Parameter(Mandatory = $false)]
        [string]$AiToolName,

        [Parameter(Mandatory = $false)]
        [string]$AiVerdict,

        [Parameter(Mandatory = $false)]
        [string[]]$AiSkillIds,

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

        $ResourceUri = "/web/api/v2.1/threats/$([System.Uri]::EscapeDataString($ThreatId))/explore/events"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ThreatId' -NameMap @{ 'ProcessNameLike' = 'processName__like' }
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

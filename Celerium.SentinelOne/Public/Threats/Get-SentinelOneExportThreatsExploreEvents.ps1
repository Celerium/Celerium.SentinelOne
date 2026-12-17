function Get-SentinelOneExportThreatsExploreEvents {
<#
    .SYNOPSIS
        Export Events

    .DESCRIPTION
        The Get-SentinelOneExportThreatsExploreEvents cmdlet invokes the GET method of the /web/api/v2.1/export/threats/{threat_id}/explore/events endpoint (Export Events)

        Export threat events in CSV or JSON format.

    .PARAMETER ThreatId
        Threat ID. Example: "225494730938493804".

    .PARAMETER Format
        Exported file format. Example: "json".

        Allowed values:
        'json', 'csv'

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

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneExportThreatsExploreEvents -ThreatId '1234567890' -Format 'json'

        Returns the result of the /web/api/v2.1/export/threats/{threat_id}/explore/events endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/export/threats/{threat_id}/explore/events
        Required permissions : Threats.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneExportThreatsExploreEvents.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ExportThreatsExploreEvents')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'threat_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ThreatId,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('json', 'csv')]
        [string]$Format,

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
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/export/threats/$([System.Uri]::EscapeDataString($ThreatId))/explore/events"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ThreatId' -NameMap @{ 'ProcessNameLike' = 'processName__like' }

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

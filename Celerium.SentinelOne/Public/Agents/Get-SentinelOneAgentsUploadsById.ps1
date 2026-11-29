function Get-SentinelOneAgentsUploadsById {
<#
    .SYNOPSIS
        Export Agent Logs

    .DESCRIPTION
        The Get-SentinelOneAgentsUploadsById cmdlet invokes the GET method of the /web/api/v2.1/agents/{agent_id}/uploads/{activity_id} endpoint (Export Agent Logs)

        Get Agent logs from Agents that match the filter. You can filter by Agent ID (run "agents" to get the ID) or by Activity ID (run "activities/types" to get the Activity ID). Send the logs to SentinelOne Support for assistance.

    .PARAMETER AgentId
        Agent ID. Example: "225494730938493804".

    .PARAMETER ActivityId
        ID of activity that logs files uploaded by agent. Example: "225494730938493804".

    .PARAMETER OutFile
        Saves the downloaded file to the defined path & returns the file object

        When not defined the file is returned as a byte array (or as text for a text file)

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAgentsUploadsById -AgentId '1234567890' -ActivityId '1234567890'

        Returns the result of the /web/api/v2.1/agents/{agent_id}/uploads/{activity_id} endpoint

    .EXAMPLE
        Get-SentinelOneAgentsUploadsById -AgentId '1234567890' -ActivityId '1234567890' -OutFile '.\download.zip'

        Saves the file of the /web/api/v2.1/agents/{agent_id}/uploads/{activity_id} endpoint to the defined path

    .NOTES
        Endpoint : GET /web/api/v2.1/agents/{agent_id}/uploads/{activity_id}
        Required permissions : Endpoints.view
        Optional permissions : Endpoints.fileFetch, Endpoints.FetchLogs, Endpoints.downloadRemoteShellTranscript, Threats.deleteQuarantinedFile

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentsUploadsById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1AgentsUploadsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('agent_id')]
        [ValidateNotNullOrEmpty()]
        [string]$AgentId,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [Alias('activity_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ActivityId,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$OutFile,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/agents/$([System.Uri]::EscapeDataString($AgentId))/uploads/$([System.Uri]::EscapeDataString($ActivityId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'AgentId', 'ActivityId'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($OutFile) { $InvokeParams.OutFile = $OutFile }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

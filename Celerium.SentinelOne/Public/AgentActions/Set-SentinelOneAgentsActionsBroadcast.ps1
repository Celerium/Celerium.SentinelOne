function Set-SentinelOneAgentsActionsBroadcast {
<#
    .SYNOPSIS
        Broadcast Message

    .DESCRIPTION
        The Set-SentinelOneAgentsActionsBroadcast cmdlet invokes the POST method of the /web/api/v2.1/agents/actions/broadcast endpoint (Broadcast Message)

        You can send a message through the Agents that users can see.
        This is useful for endpoints that have human users. This command is supported on Windows and macOS endpoints (not supported on Linux). The message is sent to all endpoints that match the filter.
        Put the message in the data parameter: "data":{"message":"<your message>"}
        The message must be 140 characters or less.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: message
        - filter (object) - Applied filter - only matched Agents will be affected by the requested action. Leave empty to apply the action on all applicable Agents.
            Properties: accountIds, activeProtection, activeThreats, activeThreats__gt, adComputerMember__contains, adComputerName__contains, adComputerQuery__contains, adQuery, adQuery__contains, adUserMember__contains, adUserName__contains, adUserQuery__contains, agentNamespace__contains, agentOperatingMode__contains, agentOperatingModes, agentOperatingModesNin, agentPodName__contains, agentVersion__between, agentVersion__gt, agentVersion__gte, agentVersion__lt, agentVersion__lte, agentVersions, agentVersionsNin, appsVulnerabilityStatuses, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneAgentsActionsBroadcast -WhatIf

        Shows the POST request to the /web/api/v2.1/agents/actions/broadcast endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/agents/actions/broadcast
        Required permissions : Endpoints.sendMessage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AgentActions/Set-SentinelOneAgentsActionsBroadcast.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1AgentsActionsBroadcast')]
    param (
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

        $ResourceUri = "/web/api/v2.1/agents/actions/broadcast"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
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

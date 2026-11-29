function Set-SentinelOneAgentsActionsFirewallLogging {
<#
    .SYNOPSIS
        Fetch Firewall Logs

    .DESCRIPTION
        The Set-SentinelOneAgentsActionsFirewallLogging cmdlet invokes the POST method of the /web/api/v2.1/agents/actions/firewall-logging endpoint (Fetch Firewall Logs)

        Get Firewall Control events in the local log file, written in clear text, for Firewall Control events of an endpoint with Firewall Control enabled. Enable the logs for Agents that match the filter.
        When Firewall Logging is enabled, you can choose if blocked traffic events go only to a local log on the endpoint (reportMgmt: false, reportLog: true), or also to Console > Activity (reportMgmt: true).
        Allowed traffic is not logged.
        Each Agent with Firewall Control Event Logging enabled keeps five log files, for a total of 100 MB maximum. The logs cycle older lines to maintain the size threshold.
        On Windows endpoints, the Firewall Control logs are in C:\ProgramData\Sentinel\logs\. Search for log files with "visible" in the filename.
        On macOS, run: sudo sentinelctl log.
        On Linux, run: sudo /opt/sentinelone/bin/sentinelctl log generate /output_path.
        Make sure the Group and Site of the Agent has Firewall Control enabled. Firewall Control requires a Control SKU.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: reportLog, reportMgmt
        - filter (object) - Applied filter - only matched Agents will be affected by the requested action. Leave empty to apply the action on all applicable Agents.
            Properties: accountIds, activeProtection, activeThreats, activeThreats__gt, adComputerMember__contains, adComputerName__contains, adComputerQuery__contains, adQuery, adQuery__contains, adUserMember__contains, adUserName__contains, adUserQuery__contains, agentNamespace__contains, agentOperatingMode__contains, agentOperatingModes, agentOperatingModesNin, agentPodName__contains, agentVersion__between, agentVersion__gt, agentVersion__gte, agentVersion__lt, agentVersion__lte, agentVersions, agentVersionsNin, appsVulnerabilityStatuses, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneAgentsActionsFirewallLogging -WhatIf

        Shows the POST request to the /web/api/v2.1/agents/actions/firewall-logging endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/agents/actions/firewall-logging
        Required permissions : Endpoints.configureFirewallLogging

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AgentActions/Set-SentinelOneAgentsActionsFirewallLogging.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1AgentsActionsFirewallLogging')]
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

        $ResourceUri = "/web/api/v2.1/agents/actions/firewall-logging"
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

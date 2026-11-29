function Set-SentinelOneAgentsActionsMarkUpToDate {
<#
    .SYNOPSIS
        Mark as up-to-date

    .DESCRIPTION
        The Set-SentinelOneAgentsActionsMarkUpToDate cmdlet invokes the POST method of the /web/api/v2.1/agents/actions/mark-up-to-date endpoint (Mark as up-to-date)

        The value of the Agent version as "up-to-date" is a useful filter for many actions. There are scenarios where the Management does not recognize a version as latest.
        For example, if Agents that were sent a new version with the update-software command did not yet report to their Management.
        You can manually mark these Agents as up-to-date.
        This command is not available to users with the SOC role.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
        - filter (object) - Applied filter - only matched Agents will be affected by the requested action. Leave empty to apply the action on all applicable Agents.
            Properties: accountIds, activeProtection, activeThreats, activeThreats__gt, adComputerMember__contains, adComputerName__contains, adComputerQuery__contains, adQuery, adQuery__contains, adUserMember__contains, adUserName__contains, adUserQuery__contains, agentNamespace__contains, agentOperatingMode__contains, agentOperatingModes, agentOperatingModesNin, agentPodName__contains, agentVersion__between, agentVersion__gt, agentVersion__gte, agentVersion__lt, agentVersion__lte, agentVersions, agentVersionsNin, appsVulnerabilityStatuses, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneAgentsActionsMarkUpToDate -WhatIf

        Shows the POST request to the /web/api/v2.1/agents/actions/mark-up-to-date endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/agents/actions/mark-up-to-date
        Required permissions : Endpoints.markAsUpToDate

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AgentActions/Set-SentinelOneAgentsActionsMarkUpToDate.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1AgentsActionsMarkUpToDate')]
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

        $ResourceUri = "/web/api/v2.1/agents/actions/mark-up-to-date"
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

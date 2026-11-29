function Set-SentinelOneGroupsMoveAgents {
<#
    .SYNOPSIS
        Move Agents

    .DESCRIPTION
        The Set-SentinelOneGroupsMoveAgents cmdlet invokes the PUT method of the /web/api/v2.1/groups/{group_id}/move-agents endpoint (Move Agents)

        Move Agents that match the filter to a Group. The Group ID (run "groups") is required and there can be only one. This will move the matched Agents that are in the same Site as the given Group.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER GroupId
        Group ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Specification of which agents should be moved
            Properties: accountIds, activeProtection, activeThreats, activeThreats__gt, adComputerMember__contains, adComputerName__contains, adComputerQuery__contains, adQuery, adQuery__contains, adUserMember__contains, adUserName__contains, adUserQuery__contains, agentIds, agentNamespace__contains, agentOperatingMode__contains, agentOperatingModes, agentOperatingModesNin, agentPodName__contains, agentVersion__between, agentVersion__gt, agentVersion__gte, agentVersion__lt, agentVersion__lte, agentVersions, agentVersionsNin, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneGroupsMoveAgents -GroupId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/groups/{group_id}/move-agents endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/groups/{group_id}/move-agents
        Required permissions : Groups.moveToGroup

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Groups/Set-SentinelOneGroupsMoveAgents.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1GroupsMoveAgents')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'group_id')]
        [ValidateNotNullOrEmpty()]
        [string]$GroupId,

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

        $ResourceUri = "/web/api/v2.1/groups/$([System.Uri]::EscapeDataString($GroupId))/move-agents"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'GroupId', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

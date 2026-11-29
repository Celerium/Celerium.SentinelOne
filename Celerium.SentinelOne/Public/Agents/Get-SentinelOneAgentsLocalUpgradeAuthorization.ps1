function Get-SentinelOneAgentsLocalUpgradeAuthorization {
<#
    .SYNOPSIS
        Get local upgrade/downgrade Agent authorization

    .DESCRIPTION
        The Get-SentinelOneAgentsLocalUpgradeAuthorization cmdlet invokes the GET method of the /web/api/v2.1/agents/{agent_id}/local-upgrade-authorization endpoint (Get local upgrade/downgrade Agent authorization)

        Get the time when authorization of local upgrades/downgrades expires

    .PARAMETER AgentId
        Agent ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAgentsLocalUpgradeAuthorization -AgentId '1234567890'

        Returns the result of the /web/api/v2.1/agents/{agent_id}/local-upgrade-authorization endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/agents/{agent_id}/local-upgrade-authorization
        Required permissions : Local Upgrade/Downgrade Authorization.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentsLocalUpgradeAuthorization.html
#>

    [CmdletBinding()]
    [Alias('Get-S1AgentsLocalUpgradeAuthorization')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'agent_id')]
        [ValidateNotNullOrEmpty()]
        [string]$AgentId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/agents/$([System.Uri]::EscapeDataString($AgentId))/local-upgrade-authorization"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'AgentId'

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

function Get-SentinelOneAgentArtifactsToken {
<#
    .SYNOPSIS
        List Access Tokens

    .DESCRIPTION
        The Get-SentinelOneAgentArtifactsToken cmdlet invokes the GET method of the /web/api/v2.1/agent-artifacts/token endpoint (List Access Tokens)

        Lists valid access tokens for the S1 Agent Artifacts Repository, with the option to filter by scope

    .PARAMETER ScopeLevel
        Scope level to list the tokens for. Possible values: 'site', 'account', 'tenant'

    .PARAMETER ScopeId
        Scope id to list the tokens for, example: '983604236220743370'

    .PARAMETER Limit
        The number of tokens to return, for example: '10'. Optional

    .PARAMETER Offset
        The number of tokens to skip before starting to collect the result, for example: '2'. Optional

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAgentArtifactsToken

        Returns the result of the /web/api/v2.1/agent-artifacts/token endpoint

    .EXAMPLE
        Get-SentinelOneAgentArtifactsToken -Limit 10

        Returns the result of the /web/api/v2.1/agent-artifacts/token endpoint limited to the defined number of items

    .NOTES
        Endpoint : GET /web/api/v2.1/agent-artifacts/token
        Required permissions : Agent Artifacts.listAccessTokens

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentArtifactsToken.html
#>

    [CmdletBinding()]
    [Alias('Get-S1AgentArtifactsToken')]
    param (
        [Parameter(Mandatory = $false)]
        [Alias('scope_level')]
        [string]$ScopeLevel,

        [Parameter(Mandatory = $false)]
        [Alias('scope_id')]
        [int64]$ScopeId,

        [Parameter(Mandatory = $false)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [int64]$Offset,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/agent-artifacts/token"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'ScopeLevel' = 'scope_level'; 'ScopeId' = 'scope_id' }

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

function Remove-SentinelOneAgentArtifactsToken {
<#
    .SYNOPSIS
        Delete Access Token

    .DESCRIPTION
        The Remove-SentinelOneAgentArtifactsToken cmdlet invokes the DELETE method of the /web/api/v2.1/agent-artifacts/token endpoint (Delete Access Token)

        Deletes an access token for the S1 Agent Artifacts Repository

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ScopeLevel
        Scope level to list the tokens for. Possible values: 'site', 'account'

    .PARAMETER ScopeId
        Scope id to list the tokens for, example: '983604236220743370'

    .PARAMETER TokenId
        token id of the token to be deleted, example: '42'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneAgentArtifactsToken -WhatIf

        Shows the DELETE request to the /web/api/v2.1/agent-artifacts/token endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/agent-artifacts/token
        Required permissions : Agent Artifacts.delete

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Agents/Remove-SentinelOneAgentArtifactsToken.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1AgentArtifactsToken')]
    param (
        [Parameter(Mandatory = $false)]
        [Alias('scope_level')]
        [string]$ScopeLevel,

        [Parameter(Mandatory = $false)]
        [Alias('scope_id')]
        [int64]$ScopeId,

        [Parameter(Mandatory = $false)]
        [Alias('token_id')]
        [int64]$TokenId,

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
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'ScopeLevel' = 'scope_level'; 'ScopeId' = 'scope_id'; 'TokenId' = 'token_id' }

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

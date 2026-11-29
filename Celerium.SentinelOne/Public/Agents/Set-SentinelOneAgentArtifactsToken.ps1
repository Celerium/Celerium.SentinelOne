function Set-SentinelOneAgentArtifactsToken {
<#
    .SYNOPSIS
        Create Access Token

    .DESCRIPTION
        The Set-SentinelOneAgentArtifactsToken cmdlet invokes the POST method of the /web/api/v2.1/agent-artifacts/token endpoint (Create Access Token)

        Creates an access token for the S1 Agent Artifacts Repository, which is needed for pulling artifacts

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - description (string) - Token description
        - scope_id (string) - Scope ID of the specified account or site
        - scope_level (string) - Scope Level of the token e.g. 'account', 'site'
        - title (string) - Token title

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneAgentArtifactsToken -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/agent-artifacts/token endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/agent-artifacts/token
        Required permissions : Agent Artifacts.create

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Agents/Set-SentinelOneAgentArtifactsToken.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1AgentArtifactsToken')]
    param (
        [Parameter(Mandatory = $true)]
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

        $ResourceUri = "/web/api/v2.1/agent-artifacts/token"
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

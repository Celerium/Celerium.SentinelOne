function Set-SentinelOneCnappVcsOnboarding {
<#
    .SYNOPSIS
        Onboard a new VCS integration

    .DESCRIPTION
        The Set-SentinelOneCnappVcsOnboarding cmdlet invokes the POST method of the /web/api/v2.1/cnapp/vcs/onboarding endpoint (Onboard a new VCS integration)

        This endpoint allows users to onboard a new VCS integration, enabling automated scanning for secrets and IaC misconfigurations.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object)
            Properties: azureOrganizationUrl, azurePersonalAccessToken, description, githubAppId, githubAppPrivateKey, githubInstallationId, gitlabPersonalAccessToken, provider, serverHost, serverPort, settings, tags, title

    .PARAMETER ScopeType
        Defines the scopeType value

    .PARAMETER ScopeIds
        Defines the scopeIds value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneCnappVcsOnboarding -Data @{ data = @{} } -ScopeType 'Example' -ScopeIds '1234567890' -WhatIf

        Shows the POST request to the /web/api/v2.1/cnapp/vcs/onboarding endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/cnapp/vcs/onboarding
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Set-SentinelOneCnappVcsOnboarding.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1CnappVcsOnboarding')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeType,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeIds,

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

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/onboarding"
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

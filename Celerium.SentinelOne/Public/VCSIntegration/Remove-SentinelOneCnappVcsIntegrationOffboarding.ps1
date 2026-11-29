function Remove-SentinelOneCnappVcsIntegrationOffboarding {
<#
    .SYNOPSIS
        Delete a VCS Integration

    .DESCRIPTION
        The Remove-SentinelOneCnappVcsIntegrationOffboarding cmdlet invokes the GET method of the /web/api/v2.1/cnapp/vcs/integration/{integrationId}/offboarding endpoint (Delete a VCS Integration)

        This API is used to off-board a VCS integration.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER IntegrationId
        Defines the integrationId value

    .PARAMETER ScopeType
        Defines the scopeType value

    .PARAMETER ScopeIds
        Defines the scopeIds value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneCnappVcsIntegrationOffboarding -IntegrationId '1234567890' -ScopeType 'Example' -ScopeIds '1234567890' -WhatIf

        Shows the GET request to the /web/api/v2.1/cnapp/vcs/integration/{integrationId}/offboarding endpoint without sending it

    .NOTES
        Endpoint : GET /web/api/v2.1/cnapp/vcs/integration/{integrationId}/offboarding
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Remove-SentinelOneCnappVcsIntegrationOffboarding.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1CnappVcsIntegrationOffboarding')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$IntegrationId,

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

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/integration/$([System.Uri]::EscapeDataString($IntegrationId))/offboarding"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'IntegrationId'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
            Destructive = $true
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (GET)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

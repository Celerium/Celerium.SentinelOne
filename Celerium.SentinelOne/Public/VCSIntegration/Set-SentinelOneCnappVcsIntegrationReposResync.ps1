function Set-SentinelOneCnappVcsIntegrationReposResync {
<#
    .SYNOPSIS
        Resync VCS Integration Repositories

    .DESCRIPTION
        The Set-SentinelOneCnappVcsIntegrationReposResync cmdlet invokes the PUT method of the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos/resync endpoint (Resync VCS Integration Repositories)

        Initiates a process to resynchronize repositories associated with the specified VCS integration

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER VcsIntegrationId
        Defines the vcsIntegrationId value

    .PARAMETER ScopeType
        Defines the scopeType value

    .PARAMETER ScopeIds
        Defines the scopeIds value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneCnappVcsIntegrationReposResync -VcsIntegrationId '1234567890' -ScopeType 'Example' -ScopeIds '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos/resync endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos/resync
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Set-SentinelOneCnappVcsIntegrationReposResync.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1CnappVcsIntegrationReposResync')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$VcsIntegrationId,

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

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/integration/$([System.Uri]::EscapeDataString($VcsIntegrationId))/repos/resync"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'VcsIntegrationId'

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

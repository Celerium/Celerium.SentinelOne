function Get-SentinelOneCnappVcsIntegrationRepos {
<#
    .SYNOPSIS
        List VCS integration repositories

    .DESCRIPTION
        The Get-SentinelOneCnappVcsIntegrationRepos cmdlet invokes the GET method of the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos endpoint (List VCS integration repositories)

        Fetches a list of repositories associated with the VCS integration

    .PARAMETER VcsIntegrationId
        Defines the vcsIntegrationId value

    .PARAMETER ScopeType
        Defines the scopeType value

    .PARAMETER ScopeIds
        Defines the scopeIds value

    .PARAMETER Limit
        Defines the limit value

    .PARAMETER Cursor
        Defines the cursor value

    .PARAMETER Skip
        Defines the skip value

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCnappVcsIntegrationRepos -VcsIntegrationId '1234567890'

        Returns the result of the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos endpoint

    .EXAMPLE
        Get-SentinelOneCnappVcsIntegrationRepos -VcsIntegrationId '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos endpoint limited to the defined number of items

    .EXAMPLE
        Get-SentinelOneCnappVcsIntegrationRepos -VcsIntegrationId '1234567890' -AllResults

        Returns every item from the /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/cnapp/vcs/integration/{vcsIntegrationId}/repos
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsIntegrationRepos.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CnappVcsIntegrationRepos')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$VcsIntegrationId,

        [Parameter(Mandatory = $false)]
        [string]$ScopeType,

        [Parameter(Mandatory = $false)]
        [string]$ScopeIds,

        [Parameter(Mandatory = $false)]
        [string]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [string]$Skip,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/integration/$([System.Uri]::EscapeDataString($VcsIntegrationId))/repos"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'VcsIntegrationId'
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

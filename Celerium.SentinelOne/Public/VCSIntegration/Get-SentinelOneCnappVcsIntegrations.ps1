function Get-SentinelOneCnappVcsIntegrations {
<#
    .SYNOPSIS
        List VCS integrations

    .DESCRIPTION
        The Get-SentinelOneCnappVcsIntegrations cmdlet invokes the GET method of the /web/api/v2.1/cnapp/vcs/integrations endpoint (List VCS integrations)

        Fetches a list of all configured VCS integrations.

    .PARAMETER ScopeType
        Defines the scopeType value

    .PARAMETER ScopeIds
        Defines the scopeIds value

    .PARAMETER Limit
        Defines the limit value

    .PARAMETER Skip
        Defines the skip value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCnappVcsIntegrations

        Returns the result of the /web/api/v2.1/cnapp/vcs/integrations endpoint

    .EXAMPLE
        Get-SentinelOneCnappVcsIntegrations -Limit 10

        Returns the result of the /web/api/v2.1/cnapp/vcs/integrations endpoint limited to the defined number of items

    .NOTES
        Endpoint : GET /web/api/v2.1/cnapp/vcs/integrations
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsIntegrations.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CnappVcsIntegrations')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$ScopeType,

        [Parameter(Mandatory = $false)]
        [string]$ScopeIds,

        [Parameter(Mandatory = $false)]
        [string]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Skip,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/integrations"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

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

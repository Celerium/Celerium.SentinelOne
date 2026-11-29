function Get-SentinelOneCnappVcsScannerPolicies {
<#
    .SYNOPSIS
        List VCS and CICD scanner policies

    .DESCRIPTION
        The Get-SentinelOneCnappVcsScannerPolicies cmdlet invokes the GET method of the /web/api/v2.1/cnapp/vcs/scanner-policies endpoint (List VCS and CICD scanner policies)

        This endpoint retrieves a list of all configured scanner policies used for VCS and CICD integrations.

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
        Get-SentinelOneCnappVcsScannerPolicies

        Returns the result of the /web/api/v2.1/cnapp/vcs/scanner-policies endpoint

    .EXAMPLE
        Get-SentinelOneCnappVcsScannerPolicies -Limit 10

        Returns the result of the /web/api/v2.1/cnapp/vcs/scanner-policies endpoint limited to the defined number of items

    .NOTES
        Endpoint : GET /web/api/v2.1/cnapp/vcs/scanner-policies
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsScannerPolicies.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CnappVcsScannerPolicies')]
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

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/scanner-policies"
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

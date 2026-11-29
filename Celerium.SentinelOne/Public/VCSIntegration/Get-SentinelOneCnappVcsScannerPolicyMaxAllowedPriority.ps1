function Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority {
<#
    .SYNOPSIS
        Get max allowed priority

    .DESCRIPTION
        The Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority cmdlet invokes the GET method of the /web/api/v2.1/cnapp/vcs/scanner-policy/max-allowed-priority endpoint (Get max allowed priority)

        This endpoint returns the maximum allowed value for the priority in scanner policies.

    .PARAMETER ScopeType
        Defines the scopeType value

    .PARAMETER ScopeIds
        Defines the scopeIds value

    .PARAMETER TargetScopeType
        Defines the targetScopeType value

    .PARAMETER TargetScopeId
        Defines the targetScopeId value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority -ScopeType 'Example' -ScopeIds '1234567890' -TargetScopeType 'Example' -TargetScopeId '1234567890'

        Returns the result of the /web/api/v2.1/cnapp/vcs/scanner-policy/max-allowed-priority endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/cnapp/vcs/scanner-policy/max-allowed-priority
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsScannerPolicyMaxAllowedPriority.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CnappVcsScannerPolicyMaxAllowedPriority')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeType,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeIds,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$TargetScopeType,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$TargetScopeId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/scanner-policy/max-allowed-priority"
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

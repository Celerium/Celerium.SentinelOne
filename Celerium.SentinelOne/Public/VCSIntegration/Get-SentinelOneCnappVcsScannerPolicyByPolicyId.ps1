function Get-SentinelOneCnappVcsScannerPolicyByPolicyId {
<#
    .SYNOPSIS
        Get a VCS and CICD scanner policy

    .DESCRIPTION
        The Get-SentinelOneCnappVcsScannerPolicyByPolicyId cmdlet invokes the GET method of the /web/api/v2.1/cnapp/vcs/scanner-policy/{policyId} endpoint (Get a VCS and CICD scanner policy)

        Get a VCS and CICD scanner policy

    .PARAMETER PolicyId
        Defines the policyId value

    .PARAMETER ScopeType
        Defines the scopeType value

    .PARAMETER ScopeIds
        Defines the scopeIds value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCnappVcsScannerPolicyByPolicyId -PolicyId '1234567890' -ScopeType 'Example' -ScopeIds '1234567890'

        Returns the result of the /web/api/v2.1/cnapp/vcs/scanner-policy/{policyId} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/cnapp/vcs/scanner-policy/{policyId}
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsScannerPolicyByPolicyId.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CnappVcsScannerPolicyByPolicyId')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$PolicyId,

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

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/scanner-policy/$([System.Uri]::EscapeDataString($PolicyId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'PolicyId'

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

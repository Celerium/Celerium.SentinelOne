function Get-SentinelOneUpgradePolicyAllPoliciesCount {
<#
    .SYNOPSIS
        All Policies OS Count

    .DESCRIPTION
        The Get-SentinelOneUpgradePolicyAllPoliciesCount cmdlet invokes the GET method of the /web/api/v2.1/upgrade-policy/all-policies-count endpoint (All Policies OS Count)

        Get the number of all policies for each OS from the given scope and the inherited scopes

    .PARAMETER ScopeLevel
        Scope level, one of 'account', 'group', 'site' or 'tenant'

    .PARAMETER ScopeId
        Scope ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUpgradePolicyAllPoliciesCount -ScopeLevel 'Example'

        Returns the result of the /web/api/v2.1/upgrade-policy/all-policies-count endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/upgrade-policy/all-policies-count
        Required permissions : Auto-Upgrade Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Get-SentinelOneUpgradePolicyAllPoliciesCount.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UpgradePolicyAllPoliciesCount')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeLevel,

        [Parameter(Mandatory = $false)]
        [string]$ScopeId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/upgrade-policy/all-policies-count"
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

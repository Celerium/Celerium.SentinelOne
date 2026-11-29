function Get-SentinelOneUpgradePolicyPoliciesCount {
<#
    .SYNOPSIS
        Policies OS Count

    .DESCRIPTION
        The Get-SentinelOneUpgradePolicyPoliciesCount cmdlet invokes the GET method of the /web/api/v2.1/upgrade-policy/policies-count endpoint (Policies OS Count)

        Get the number of policies for each OS, for a given scope level and id

    .PARAMETER ScopeLevel
        Scope level, one of 'account', 'group', 'site' or 'tenant'

    .PARAMETER ScopeId
        Scope ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUpgradePolicyPoliciesCount -ScopeLevel 'Example'

        Returns the result of the /web/api/v2.1/upgrade-policy/policies-count endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/upgrade-policy/policies-count
        Required permissions : Auto-Upgrade Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Get-SentinelOneUpgradePolicyPoliciesCount.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UpgradePolicyPoliciesCount')]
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

        $ResourceUri = "/web/api/v2.1/upgrade-policy/policies-count"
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

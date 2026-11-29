function Get-SentinelOneUpgradePolicyParentPolicies {
<#
    .SYNOPSIS
        Get Parent Policies

    .DESCRIPTION
        The Get-SentinelOneUpgradePolicyParentPolicies cmdlet invokes the GET method of the /web/api/v2.1/upgrade-policy/parent-policies endpoint (Get Parent Policies)

        Get paginated and ordered parent policies by a given scope

    .PARAMETER ScopeLevel
        Scope level, one of 'account', 'group', 'site' or 'tenant'

    .PARAMETER OsType
        OS type, one of 'linux', 'macos' or 'windows'

    .PARAMETER Limit
        Limit number of returned items. Should be more than 1. Example: '10'.

    .PARAMETER Skip
        Skip first number of items. Example: '0'.

    .PARAMETER SortBy
        The column to sort the results by. Example: 'priority'.

    .PARAMETER SortOrder
        Sort direction. Could be 'asc' or 'desc'.

    .PARAMETER ScopeId
        Scope ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUpgradePolicyParentPolicies -ScopeLevel 'Example' -OsType 'Example' -Limit 10 -Skip 10 -SortBy 'Example' -SortOrder 'Example'

        Returns the result of the /web/api/v2.1/upgrade-policy/parent-policies endpoint

    .EXAMPLE
        Get-SentinelOneUpgradePolicyParentPolicies -ScopeLevel 'Example' -OsType 'Example' -Limit 10 -Skip 10 -SortBy 'Example' -SortOrder 'Example' -Limit 10

        Returns the result of the /web/api/v2.1/upgrade-policy/parent-policies endpoint limited to the defined number of items

    .NOTES
        Endpoint : GET /web/api/v2.1/upgrade-policy/parent-policies
        Required permissions : Auto-Upgrade Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Get-SentinelOneUpgradePolicyParentPolicies.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UpgradePolicyParentPolicies')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeLevel,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$OsType,

        [Parameter(Mandatory = $true)]
        [int64]$Limit,

        [Parameter(Mandatory = $true)]
        [int64]$Skip,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$SortBy,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$SortOrder,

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

        $ResourceUri = "/web/api/v2.1/upgrade-policy/parent-policies"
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

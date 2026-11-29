function Get-SentinelOneUpgradePolicyAvailablePackages {
<#
    .SYNOPSIS
        Get Available Packages

    .DESCRIPTION
        The Get-SentinelOneUpgradePolicyAvailablePackages cmdlet invokes the GET method of the /web/api/v2.1/upgrade-policy/available-packages endpoint (Get Available Packages)

        Get Available Packages

    .PARAMETER ScopeLevel
        Scope level, one of 'account', 'group', 'site' or 'tenant'

    .PARAMETER OsType
        OS type, one of 'linux', 'macos' or 'windows'

    .PARAMETER ScopeId
        Scope ID

    .PARAMETER DisplayNameContains
        Partially match the name of the package, e.g. '22.1 GA'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUpgradePolicyAvailablePackages -ScopeLevel 'Example' -OsType 'Example'

        Returns the result of the /web/api/v2.1/upgrade-policy/available-packages endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/upgrade-policy/available-packages
        Required permissions : Auto-Upgrade Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Get-SentinelOneUpgradePolicyAvailablePackages.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UpgradePolicyAvailablePackages')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeLevel,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$OsType,

        [Parameter(Mandatory = $false)]
        [string]$ScopeId,

        [Parameter(Mandatory = $false)]
        [Alias('displayName__contains')]
        [string]$DisplayNameContains,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/upgrade-policy/available-packages"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'DisplayNameContains' = 'displayName__contains' }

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

function Set-SentinelOneUpgradePolicyPolicies {
<#
    .SYNOPSIS
        Deactivate Policies

    .DESCRIPTION
        The Set-SentinelOneUpgradePolicyPolicies cmdlet invokes the POST method of the /web/api/v2.1/upgrade-policy/policies endpoint (Deactivate Policies)

        Deactivate all policies

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ScopeLevel
        Scope level, one of 'account', 'group', 'site' or 'tenant'

    .PARAMETER OsType
        OS type, one of 'linux', 'macos' or 'windows'

    .PARAMETER ScopeId
        Scope ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUpgradePolicyPolicies -ScopeLevel 'Example' -OsType 'Example' -WhatIf

        Shows the POST request to the /web/api/v2.1/upgrade-policy/policies endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/upgrade-policy/policies
        Required permissions : Auto-Upgrade Policy.disableAllPolicies

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/AutoUpgradePolicy/Set-SentinelOneUpgradePolicyPolicies.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UpgradePolicyPolicies')]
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
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/upgrade-policy/policies"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

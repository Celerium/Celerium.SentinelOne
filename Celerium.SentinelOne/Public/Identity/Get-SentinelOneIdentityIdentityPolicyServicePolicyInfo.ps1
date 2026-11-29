function Get-SentinelOneIdentityIdentityPolicyServicePolicyInfo {
<#
    .SYNOPSIS
        Get Policy Info for Agent

    .DESCRIPTION
        The Get-SentinelOneIdentityIdentityPolicyServicePolicyInfo cmdlet invokes the GET method of the /web/api/v2.1/identity/identity-policy-service/api/policy-info endpoint (Get Policy Info for Agent)

        Returns the active DC and Conditional Access policy configuration for the scope of a given agent UUID.

    .PARAMETER Uuid
        Agent UUID

    .PARAMETER AccountIds
        Account-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER SiteIds
        Site-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER GroupIds
        Group-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServicePolicyInfo -Uuid '1234567890'

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/policy-info endpoint

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServicePolicyInfo -Uuid '1234567890' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/policy-info endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/identity-policy-service/api/policy-info
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityIdentityPolicyServicePolicyInfo.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityIdentityPolicyServicePolicyInfo')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Uuid,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$GroupIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/identity/identity-policy-service/api/policy-info"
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

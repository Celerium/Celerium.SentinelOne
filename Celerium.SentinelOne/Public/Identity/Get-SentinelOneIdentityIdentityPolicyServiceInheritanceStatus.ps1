function Get-SentinelOneIdentityIdentityPolicyServiceInheritanceStatus {
<#
    .SYNOPSIS
        Get Inheritance Status

    .DESCRIPTION
        The Get-SentinelOneIdentityIdentityPolicyServiceInheritanceStatus cmdlet invokes the GET method of the /web/api/v2.1/identity/identity-policy-service/api/getInheritanceStatus endpoint (Get Inheritance Status)

        Returns the current policy inheritance status for the authenticated scope

    .PARAMETER AccountIds
        Account-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER SiteIds
        Site-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER GroupIds
        Group-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServiceInheritanceStatus

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/getInheritanceStatus endpoint

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServiceInheritanceStatus -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/getInheritanceStatus endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/identity-policy-service/api/getInheritanceStatus
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityIdentityPolicyServiceInheritanceStatus.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityIdentityPolicyServiceInheritanceStatus')]
    param (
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

        $ResourceUri = "/web/api/v2.1/identity/identity-policy-service/api/getInheritanceStatus"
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

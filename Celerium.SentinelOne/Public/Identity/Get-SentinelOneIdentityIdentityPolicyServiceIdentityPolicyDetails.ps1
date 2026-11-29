function Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails {
<#
    .SYNOPSIS
        Get Identity Policy Details

    .DESCRIPTION
        The Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails cmdlet invokes the GET method of the /web/api/v2.1/identity/identity-policy-service/api/getIdentityPolicyDetails endpoint (Get Identity Policy Details)

        Returns full details for a specific policy by ID.

    .PARAMETER PolicyId
        UUID of the policy

    .PARAMETER AccountIds
        Account-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER SiteIds
        Site-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER GroupIds
        Group-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails -PolicyId '1234567890'

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/getIdentityPolicyDetails endpoint

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails -PolicyId '1234567890' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/getIdentityPolicyDetails endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/identity-policy-service/api/getIdentityPolicyDetails
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityIdentityPolicyServiceIdentityPolicyDetails.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityIdentityPolicyServiceIdentityPolicyDetails')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$PolicyId,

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

        $ResourceUri = "/web/api/v2.1/identity/identity-policy-service/api/getIdentityPolicyDetails"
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

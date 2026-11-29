function Get-SentinelOneIdentityIdentityPolicyServiceAdServiceAccounts {
<#
    .SYNOPSIS
        Get Service Accounts

    .DESCRIPTION
        The Get-SentinelOneIdentityIdentityPolicyServiceAdServiceAccounts cmdlet invokes the GET method of the /web/api/v2.1/identity/identity-policy-service/api/adServiceAccounts endpoint (Get Service Accounts)

        Returns the list of service account AD objects for the given domains.

    .PARAMETER Domains
        List of AD domain names

    .PARAMETER AccountIds
        Account-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER SiteIds
        Site-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER GroupIds
        Group-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServiceAdServiceAccounts -Domains 'Example'

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/adServiceAccounts endpoint

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServiceAdServiceAccounts -Domains 'Example' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/adServiceAccounts endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/identity-policy-service/api/adServiceAccounts
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityIdentityPolicyServiceAdServiceAccounts.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityIdentityPolicyServiceAdServiceAccounts')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string[]]$Domains,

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

        $MultiValue = @()

        $ResourceUri = "/web/api/v2.1/identity/identity-policy-service/api/adServiceAccounts"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters
        $MultiValue = @('domains')

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($MultiValue.Count) { $InvokeParams.MultiValueParameter = $MultiValue }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

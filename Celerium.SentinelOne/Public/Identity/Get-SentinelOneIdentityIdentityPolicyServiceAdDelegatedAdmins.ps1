function Get-SentinelOneIdentityIdentityPolicyServiceAdDelegatedAdmins {
<#
    .SYNOPSIS
        Get Delegated Admins

    .DESCRIPTION
        The Get-SentinelOneIdentityIdentityPolicyServiceAdDelegatedAdmins cmdlet invokes the GET method of the /web/api/v2.1/identity/identity-policy-service/api/adDelegatedAdmins endpoint (Get Delegated Admins)

        Returns the list of delegated admin objects for the given domains.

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
        Get-SentinelOneIdentityIdentityPolicyServiceAdDelegatedAdmins -Domains 'Example'

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/adDelegatedAdmins endpoint

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServiceAdDelegatedAdmins -Domains 'Example' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/adDelegatedAdmins endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/identity-policy-service/api/adDelegatedAdmins
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityIdentityPolicyServiceAdDelegatedAdmins.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityIdentityPolicyServiceAdDelegatedAdmins')]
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

        $ResourceUri = "/web/api/v2.1/identity/identity-policy-service/api/adDelegatedAdmins"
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

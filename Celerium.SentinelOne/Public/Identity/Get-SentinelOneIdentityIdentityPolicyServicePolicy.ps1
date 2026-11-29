function Get-SentinelOneIdentityIdentityPolicyServicePolicy {
<#
    .SYNOPSIS
        Get Policy List

    .DESCRIPTION
        The Get-SentinelOneIdentityIdentityPolicyServicePolicy cmdlet invokes the GET method of the /web/api/v2.1/identity/identity-policy-service/api/getPolicy endpoint (Get Policy List)

        Fetches paginated policy list for a given scope and descendant scopes.

    .PARAMETER Limit
        Number of items per page. Must be 1 or greater.

        Default value: 10

    .PARAMETER AccountIds
        Account-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER SiteIds
        Site-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER GroupIds
        Group-level scope. Provide exactly one of: accountIds, siteIds, or groupIds.

    .PARAMETER Cursor
        Pagination cursor from previous response.

    .PARAMETER SortBy
        Field to sort by.

        Allowed values:
        'NAME', 'POLICY_STATUS', 'APPLY_ON_CURRENT_SCOPE', 'SCOPE_LEVEL', 'SERVER_DEPLOYMENT_TYPE', 'CREATE_TIMESTAMP', 'CREATED_BY', 'LAST_MODIFIED_BY', 'LAST_TIMESTAMP', 'POLICY_TYPE', 'DOMAIN', 'MFA_CONNECTOR_TYPE'

    .PARAMETER SortOrder
        Sort direction.

        Allowed values:
        'ASC', 'DESC'

    .PARAMETER Query
        Free-text search query.

    .PARAMETER Status
        Filter by policy status.

        Allowed values:
        'ACTIVE', 'INACTIVE'

    .PARAMETER ApplyOnWindowsServer
        Filter by Windows server deployment.

        Allowed values:
        'YES', 'NO'

    .PARAMETER Scope
        Filter by scope type(s).

        Allowed values:
        'ACCOUNT', 'SITE', 'GROUP'

    .PARAMETER PolicyType
        Filter by policy type.

        Allowed values:
        'CAPOLICY', 'DC', 'CLIENTPOLICY'

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServicePolicy -Limit 10

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/getPolicy endpoint

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServicePolicy -Limit 10 -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/identity/identity-policy-service/api/getPolicy endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneIdentityIdentityPolicyServicePolicy -Limit 10 -AllResults

        Returns every item from the /web/api/v2.1/identity/identity-policy-service/api/getPolicy endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/identity-policy-service/api/getPolicy
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityIdentityPolicyServicePolicy.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityIdentityPolicyServicePolicy')]
    param (
        [Parameter(Mandatory = $true)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [ValidateSet('NAME', 'POLICY_STATUS', 'APPLY_ON_CURRENT_SCOPE', 'SCOPE_LEVEL', 'SERVER_DEPLOYMENT_TYPE', 'CREATE_TIMESTAMP', 'CREATED_BY', 'LAST_MODIFIED_BY', 'LAST_TIMESTAMP', 'POLICY_TYPE', 'DOMAIN', 'MFA_CONNECTOR_TYPE')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('ASC', 'DESC')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('ACTIVE', 'INACTIVE')]
        [string]$Status,

        [Parameter(Mandatory = $false)]
        [Alias('apply_on_windows_server')]
        [ValidateSet('YES', 'NO')]
        [string]$ApplyOnWindowsServer,

        [Parameter(Mandatory = $false)]
        [ValidateSet('ACCOUNT', 'SITE', 'GROUP')]
        [string[]]$Scope,

        [Parameter(Mandatory = $false)]
        [ValidateSet('CAPOLICY', 'DC', 'CLIENTPOLICY')]
        [string]$PolicyType,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults,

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

        $ResourceUri = "/web/api/v2.1/identity/identity-policy-service/api/getPolicy"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'ApplyOnWindowsServer' = 'apply_on_windows_server' }
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }
        $MultiValue = @('scope')

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }
        if ($MultiValue.Count) { $InvokeParams.MultiValueParameter = $MultiValue }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

function Get-SentinelOneExportUsers {
<#
    .SYNOPSIS
        Export Users

    .DESCRIPTION
        The Get-SentinelOneExportUsers cmdlet invokes the GET method of the /web/api/v2.1/export/users endpoint (Export Users)

        Export User data to a CSV, for Users that match the filter.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Source
        User Source. Example: "mgmt".

        Allowed values:
        'mgmt', 'sso_saml', 'active_directory', 'global'

    .PARAMETER Sources
        Source in. Example: "mgmt".

        Allowed values:
        'mgmt', 'sso_saml', 'active_directory', 'global'

    .PARAMETER Email
        Email. Example: "admin@sentinelone.com".

    .PARAMETER EmailContains
        Match email partially (substring)

    .PARAMETER EmailReadOnly
        True if email cannot be changed

    .PARAMETER FullName
        Full name

    .PARAMETER FullNameContains
        Match full name partially (substring)

    .PARAMETER FullNameReadOnly
        True if full name cannot be changed

    .PARAMETER FirstLogin
        First login. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastLogin
        Last login. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DateJoined
        Date joined. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER GroupsReadOnly
        [DEPRECATED] True if permissions cannot be changed

    .PARAMETER TwoFaEnabled
        Two fa enabled

    .PARAMETER PrimaryTwoFaMethod
        Primary two fa method

    .PARAMETER EmailVerified
        Return only verified/unverified users

    .PARAMETER Query
        Full text search for fields: full_name, email, description

    .PARAMETER Ids
        List of user IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER RoleIds
        List of rbac roles to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER TwoFaStatus
        Two fa status

    .PARAMETER TwoFaStatuses
        Two fa status in

    .PARAMETER CanGenerateApiToken
        Can generate api token

    .PARAMETER HasValidApiToken
        Has valid api token

    .PARAMETER LastActivationLt
        User was last active before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastActivationLte
        User was last active before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastActivationGt
        User was last active after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastActivationGte
        User was last active after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER LastActivationBetween
        Date range for when the user was last active (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER ApiTokenExpiresAtLt
        API token expires before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ApiTokenExpiresAtLte
        API token expires before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ApiTokenExpiresAtGt
        API token expires after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ApiTokenExpiresAtGte
        API token expires after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER ApiTokenExpiresAtBetween
        Date range for when the API token expires (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER CreatedAtLt
        User was created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        User was created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        User was created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        User was created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Date range for when the user was created (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneExportUsers

        Returns the result of the /web/api/v2.1/export/users endpoint

    .EXAMPLE
        Get-SentinelOneExportUsers -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/export/users endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/export/users
        Required permissions : Users.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneExportUsers.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ExportUsers')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('mgmt', 'sso_saml', 'active_directory', 'global')]
        [string]$Source,

        [Parameter(Mandatory = $false)]
        [ValidateSet('mgmt', 'sso_saml', 'active_directory', 'global')]
        [string[]]$Sources,

        [Parameter(Mandatory = $false)]
        [string]$Email,

        [Parameter(Mandatory = $false)]
        [Alias('email__contains')]
        [string[]]$EmailContains,

        [Parameter(Mandatory = $false)]
        [bool]$EmailReadOnly,

        [Parameter(Mandatory = $false)]
        [string]$FullName,

        [Parameter(Mandatory = $false)]
        [Alias('fullName__contains')]
        [string[]]$FullNameContains,

        [Parameter(Mandatory = $false)]
        [bool]$FullNameReadOnly,

        [Parameter(Mandatory = $false)]
        [string]$FirstLogin,

        [Parameter(Mandatory = $false)]
        [string]$LastLogin,

        [Parameter(Mandatory = $false)]
        [string]$DateJoined,

        [Parameter(Mandatory = $false)]
        [bool]$GroupsReadOnly,

        [Parameter(Mandatory = $false)]
        [bool]$TwoFaEnabled,

        [Parameter(Mandatory = $false)]
        [string]$PrimaryTwoFaMethod,

        [Parameter(Mandatory = $false)]
        [bool]$EmailVerified,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$RoleIds,

        [Parameter(Mandatory = $false)]
        [string]$TwoFaStatus,

        [Parameter(Mandatory = $false)]
        [string[]]$TwoFaStatuses,

        [Parameter(Mandatory = $false)]
        [bool]$CanGenerateApiToken,

        [Parameter(Mandatory = $false)]
        [bool]$HasValidApiToken,

        [Parameter(Mandatory = $false)]
        [Alias('lastActivation__lt')]
        [string]$LastActivationLt,

        [Parameter(Mandatory = $false)]
        [Alias('lastActivation__lte')]
        [string]$LastActivationLte,

        [Parameter(Mandatory = $false)]
        [Alias('lastActivation__gt')]
        [string]$LastActivationGt,

        [Parameter(Mandatory = $false)]
        [Alias('lastActivation__gte')]
        [string]$LastActivationGte,

        [Parameter(Mandatory = $false)]
        [Alias('lastActivation__between')]
        [string]$LastActivationBetween,

        [Parameter(Mandatory = $false)]
        [Alias('apiTokenExpiresAt__lt')]
        [string]$ApiTokenExpiresAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('apiTokenExpiresAt__lte')]
        [string]$ApiTokenExpiresAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('apiTokenExpiresAt__gt')]
        [string]$ApiTokenExpiresAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('apiTokenExpiresAt__gte')]
        [string]$ApiTokenExpiresAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('apiTokenExpiresAt__between')]
        [string]$ApiTokenExpiresAtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/export/users"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'EmailContains' = 'email__contains'; 'FullNameContains' = 'fullName__contains'; 'LastActivationLt' = 'lastActivation__lt'; 'LastActivationLte' = 'lastActivation__lte'; 'LastActivationGt' = 'lastActivation__gt'; 'LastActivationGte' = 'lastActivation__gte'; 'LastActivationBetween' = 'lastActivation__between'; 'ApiTokenExpiresAtLt' = 'apiTokenExpiresAt__lt'; 'ApiTokenExpiresAtLte' = 'apiTokenExpiresAt__lte'; 'ApiTokenExpiresAtGt' = 'apiTokenExpiresAt__gt'; 'ApiTokenExpiresAtGte' = 'apiTokenExpiresAt__gte'; 'ApiTokenExpiresAtBetween' = 'apiTokenExpiresAt__between'; 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between' }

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

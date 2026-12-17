function Get-SentinelOneUsers {
<#
    .SYNOPSIS
        List users / Get User

    .DESCRIPTION
        Parameter set [ List ] - The Get-SentinelOneUsers cmdlet invokes the GET method of the /web/api/v2.1/users endpoint (List users)

        Get a list of users.

        Parameter set [ ById ] - The Get-SentinelOneUsers cmdlet invokes the GET method of the /web/api/v2.1/users/{user_id} endpoint (Get User)

        Get a user by ID.

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'createdAt', 'fullName', 'firstLogin', 'lastLogin', 'source', 'email', 'emailVerified', 'dateJoined', 'twoFaEnabled', 'twoFaStatus', 'apiTokenCreatedAt', 'apiTokenExpiresAt', 'canGenerateApiToken'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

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

    .PARAMETER UserId
        User ID. Example: "225494730938493804".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUsers

        Returns the result of the /web/api/v2.1/users endpoint

    .EXAMPLE
        Get-SentinelOneUsers -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/users endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneUsers -AllResults

        Returns every item from the /web/api/v2.1/users endpoint by following the pagination cursor

    .EXAMPLE
        Get-SentinelOneUsers -UserId '1234567890'

        Returns the result of the /web/api/v2.1/users/{user_id} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/users
        Endpoint : GET /web/api/v2.1/users/{user_id}
        Required permissions : Users.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneUsers.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-S1Users', 'Get-SentinelOneUsersById', 'Get-S1UsersById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('id', 'user_id')]
        [ValidateNotNullOrEmpty()]
        [string]$UserId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateRange(0, 100000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Cursor,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('id', 'createdAt', 'fullName', 'firstLogin', 'lastLogin', 'source', 'email', 'emailVerified', 'dateJoined', 'twoFaEnabled', 'twoFaStatus', 'apiTokenCreatedAt', 'apiTokenExpiresAt', 'canGenerateApiToken')]
        [string]$SortBy,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('mgmt', 'sso_saml', 'active_directory', 'global')]
        [string]$Source,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('mgmt', 'sso_saml', 'active_directory', 'global')]
        [string[]]$Sources,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Email,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('email__contains')]
        [string[]]$EmailContains,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$EmailReadOnly,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$FullName,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('fullName__contains')]
        [string[]]$FullNameContains,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$FullNameReadOnly,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$FirstLogin,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$LastLogin,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$DateJoined,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$GroupsReadOnly,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$TwoFaEnabled,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$PrimaryTwoFaMethod,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$EmailVerified,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Query,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$Ids,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$RoleIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$TwoFaStatus,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$TwoFaStatuses,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$CanGenerateApiToken,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [bool]$HasValidApiToken,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('lastActivation__lt')]
        [string]$LastActivationLt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('lastActivation__lte')]
        [string]$LastActivationLte,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('lastActivation__gt')]
        [string]$LastActivationGt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('lastActivation__gte')]
        [string]$LastActivationGte,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('lastActivation__between')]
        [string]$LastActivationBetween,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('apiTokenExpiresAt__lt')]
        [string]$ApiTokenExpiresAtLt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('apiTokenExpiresAt__lte')]
        [string]$ApiTokenExpiresAtLte,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('apiTokenExpiresAt__gt')]
        [string]$ApiTokenExpiresAtGt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('apiTokenExpiresAt__gte')]
        [string]$ApiTokenExpiresAtGte,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('apiTokenExpiresAt__between')]
        [string]$ApiTokenExpiresAtBetween,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/web/api/v2.1/users/$([System.Uri]::EscapeDataString($UserId))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'UserId'
            }
            default {
                $ResourceUri = "/web/api/v2.1/users"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'EmailContains' = 'email__contains'; 'FullNameContains' = 'fullName__contains'; 'LastActivationLt' = 'lastActivation__lt'; 'LastActivationLte' = 'lastActivation__lte'; 'LastActivationGt' = 'lastActivation__gt'; 'LastActivationGte' = 'lastActivation__gte'; 'LastActivationBetween' = 'lastActivation__between'; 'ApiTokenExpiresAtLt' = 'apiTokenExpiresAt__lt'; 'ApiTokenExpiresAtLte' = 'apiTokenExpiresAt__lte'; 'ApiTokenExpiresAtGt' = 'apiTokenExpiresAt__gt'; 'ApiTokenExpiresAtGte' = 'apiTokenExpiresAt__gte'; 'ApiTokenExpiresAtBetween' = 'apiTokenExpiresAt__between'; 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between' }
                if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }
            }
        }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

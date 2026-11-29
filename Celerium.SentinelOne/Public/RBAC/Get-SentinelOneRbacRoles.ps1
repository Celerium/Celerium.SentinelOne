function Get-SentinelOneRbacRoles {
<#
    .SYNOPSIS
        Get All Roles

    .DESCRIPTION
        The Get-SentinelOneRbacRoles cmdlet invokes the GET method of the /web/api/v2.1/rbac/roles endpoint (Get All Roles)

        See roles assigned to users that match the filter, a basic description of the roles, and the number of users for each role.
        Role-Based Access Control (RBAC) has predefined roles. (Currently, customized roles are not supported.), This command gives the ID of the role, which you can use in other commands.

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
        'id', 'description', 'usersInRoles', 'creator', 'siteName', 'createdAt', 'updatedAt', 'updatedBy', 'accountName', 'name'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER Name
        Return RBAC role matching the name

    .PARAMETER CreatedAtLt
        Return RBAC roles created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Return RBAC roles created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Return RBAC roles created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Return RBAC roles created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Return RBAC roles created within this range (inclusive). Example: "1514978764288-1514978999999".

    .PARAMETER UpdatedAtLt
        Return RBAC roles updated before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGt
        Return RBAC roles updated after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        Return RBAC roles updated before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        Return RBAC roles updated after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtBetween
        Return RBAC roles updated within this range (inclusive). Example: "1514978764288-1514978999999".

    .PARAMETER Query
        Free text search on role name, and description

    .PARAMETER Ids
        List of ids to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER TenancyIds
        List of Tenancies IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Creator
        Email of the creating user

    .PARAMETER CreatorId
        Id of the creating user. Example: "225494730938493804".

    .PARAMETER UpdatedBy
        Email of the updating user

    .PARAMETER UpdatedById
        Id of the updating user. Example: "225494730938493804".

    .PARAMETER CreatedAt
        Created at. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAt
        Updated at. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER Description
        Description

    .PARAMETER AccountName
        Name of the account that contains the role

    .PARAMETER SiteName
        Name of the site that contains the role

    .PARAMETER IncludeParents
        Include parent scopes roles

        Default value: True

    .PARAMETER IncludeChildren
        Include child scopes roles

        Default value: False

    .PARAMETER PredefinedRole
        Filter only system/custom roles

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRbacRoles

        Returns the result of the /web/api/v2.1/rbac/roles endpoint

    .EXAMPLE
        Get-SentinelOneRbacRoles -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/rbac/roles endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneRbacRoles -AllResults

        Returns every item from the /web/api/v2.1/rbac/roles endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/rbac/roles
        Required permissions : Roles.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RBAC/Get-SentinelOneRbacRoles.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RbacRoles')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'description', 'usersInRoles', 'creator', 'siteName', 'createdAt', 'updatedAt', 'updatedBy', 'accountName', 'name')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lt')]
        [string]$UpdatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gt')]
        [string]$UpdatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__lte')]
        [string]$UpdatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gte')]
        [string]$UpdatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__between')]
        [string]$UpdatedAtBetween,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$TenancyIds,

        [Parameter(Mandatory = $false)]
        [string]$Creator,

        [Parameter(Mandatory = $false)]
        [string]$CreatorId,

        [Parameter(Mandatory = $false)]
        [string]$UpdatedBy,

        [Parameter(Mandatory = $false)]
        [string]$UpdatedById,

        [Parameter(Mandatory = $false)]
        [string]$CreatedAt,

        [Parameter(Mandatory = $false)]
        [string]$UpdatedAt,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [string]$AccountName,

        [Parameter(Mandatory = $false)]
        [string]$SiteName,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeParents,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeChildren,

        [Parameter(Mandatory = $false)]
        [bool]$PredefinedRole,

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

        $ResourceUri = "/web/api/v2.1/rbac/roles"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between'; 'UpdatedAtLt' = 'updatedAt__lt'; 'UpdatedAtGt' = 'updatedAt__gt'; 'UpdatedAtLte' = 'updatedAt__lte'; 'UpdatedAtGte' = 'updatedAt__gte'; 'UpdatedAtBetween' = 'updatedAt__between' }
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }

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

function Get-SentinelOneServiceUsers {
<#
    .SYNOPSIS
        Get Service Users / Get Service User

    .DESCRIPTION
        Parameter set [ List ] - The Get-SentinelOneServiceUsers cmdlet invokes the GET method of the /web/api/v2.1/service-users endpoint (Get Service Users)

        Get a list of service users.

        Parameter set [ ById ] - The Get-SentinelOneServiceUsers cmdlet invokes the GET method of the /web/api/v2.1/service-users/{service_user_id} endpoint (Get Service User)

        Get a specific service user by ID.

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
        'id', 'createdAt', 'updatedAt', 'name', 'fullName', 'description', 'firstLogin', 'lastLogin', 'dateJoined', 'roleId', 'apiTokenCreatedAt', 'apiTokenExpiresAt', 'lastActivation', 'createdByName', 'updatedByName'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Ids
        List of service user IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Query
        Full text search for fields: full_name, email, description

    .PARAMETER RoleIds
        List of rbac roles to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER ServiceUserId
        Service User ID. Example: "225494730938493804".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneServiceUsers

        Returns the result of the /web/api/v2.1/service-users endpoint

    .EXAMPLE
        Get-SentinelOneServiceUsers -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/service-users endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneServiceUsers -AllResults

        Returns every item from the /web/api/v2.1/service-users endpoint by following the pagination cursor

    .EXAMPLE
        Get-SentinelOneServiceUsers -ServiceUserId '1234567890'

        Returns the result of the /web/api/v2.1/service-users/{service_user_id} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/service-users
        Endpoint : GET /web/api/v2.1/service-users/{service_user_id}
        Required permissions : Service Users.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Get-SentinelOneServiceUsers.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-S1ServiceUsers', 'Get-SentinelOneServiceUsersById', 'Get-S1ServiceUsersById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('id', 'service_user_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ServiceUserId,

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
        [ValidateSet('id', 'createdAt', 'updatedAt', 'name', 'fullName', 'description', 'firstLogin', 'lastLogin', 'dateJoined', 'roleId', 'apiTokenCreatedAt', 'apiTokenExpiresAt', 'lastActivation', 'createdByName', 'updatedByName')]
        [string]$SortBy,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$Ids,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Query,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string[]]$RoleIds,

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
                $ResourceUri = "/web/api/v2.1/service-users/$([System.Uri]::EscapeDataString($ServiceUserId))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ServiceUserId'
            }
            default {
                $ResourceUri = "/web/api/v2.1/service-users"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters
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

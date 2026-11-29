function Get-SentinelOneRemoteOpsForensicsCollectionProfiles {
<#
    .SYNOPSIS
        Get list of available Collection profiles

    .DESCRIPTION
        The Get-SentinelOneRemoteOpsForensicsCollectionProfiles cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/forensics/collection-profiles endpoint (Get list of available Collection profiles)

        Get list of available Forensics collection profiles. The list may be narrowed by specifying filter parameter. Profiles are inherited between scopes in both upward and downward directions, e.g. profiles on parent Account and Tenant scopes are returned when querying for a Site scope, and profiles on a Site scopes are returned when querying its parent Account. Bundled profiles are available regardless of requested scqpe. If scope is not specified in filter, the scopes of the requesting user are considered.

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER AutoTriggeringCompatible
        Fetch auto triggering compatible profiles

        Default value: False

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Ids
        A list of collection profiles IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER OsTypes
        Os types. Example: "linux".

        Allowed values:
        'linux', 'macos', 'windows'

    .PARAMETER Query
        Keyword to search in Collection profile name / description

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'createdAt', 'mgmtId', 'scopeId', 'name', 'osTypes', 'version', 'scopeLevel', 'scopePath', 'creator'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteOpsForensicsCollectionProfiles

        Returns the result of the /web/api/v2.1/remote-ops/forensics/collection-profiles endpoint

    .EXAMPLE
        Get-SentinelOneRemoteOpsForensicsCollectionProfiles -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/remote-ops/forensics/collection-profiles endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneRemoteOpsForensicsCollectionProfiles -AllResults

        Returns every item from the /web/api/v2.1/remote-ops/forensics/collection-profiles endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-ops/forensics/collection-profiles
        Required permissions : Remote Ops Forensics.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsCollectionProfiles.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteOpsForensicsCollectionProfiles')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [bool]$AutoTriggeringCompatible,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [ValidateSet('linux', 'macos', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'createdAt', 'mgmtId', 'scopeId', 'name', 'osTypes', 'version', 'scopeLevel', 'scopePath', 'creator')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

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

        $ResourceUri = "/web/api/v2.1/remote-ops/forensics/collection-profiles"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters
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

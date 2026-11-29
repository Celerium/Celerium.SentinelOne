function Get-SentinelOneTags {
<#
    .SYNOPSIS
        Get Tags

    .DESCRIPTION
        The Get-SentinelOneTags cmdlet invokes the GET method of the /web/api/v2.1/tags endpoint (Get Tags)

        Get tags.

    .PARAMETER Type
        Type in. Example: "firewall".

        Allowed values:
        'firewall', 'network-quarantine', 'device-inventory'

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
        'id', 'type', 'scope', 'query'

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

    .PARAMETER Ids
        List of IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Query
        Free text search on tag name

    .PARAMETER Scope
        Return tags from given scope level. Example: "account".

        Allowed values:
        'account', 'site', 'global', 'group'

    .PARAMETER NameContains
        Free-text filter by tag name. Example: "tag_name,tag_na".

    .PARAMETER OnlyParents
        If true returns all tags possible to inherit from parent scopes, otherwise returns all tags already inherited and tags from this scope.

        Default value: False

    .PARAMETER Kind
        Returns tags of this specific kind

    .PARAMETER DisablePagination
        If true, all tags for requested filters will be returned

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneTags -Type 'firewall'

        Returns the result of the /web/api/v2.1/tags endpoint

    .EXAMPLE
        Get-SentinelOneTags -Type 'firewall' -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/tags endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneTags -Type 'firewall' -AllResults

        Returns every item from the /web/api/v2.1/tags endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/tags
        Required permissions : N/A
        Optional permissions : Firewall Control.view, Network Quarantine Control.view, Ranger.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Tags/Get-SentinelOneTags.html
#>

    [CmdletBinding()]
    [Alias('Get-S1Tags')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('firewall', 'network-quarantine', 'device-inventory')]
        [string[]]$Type,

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
        [ValidateSet('id', 'type', 'scope', 'query')]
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
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('account', 'site', 'global', 'group')]
        [string]$Scope,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [bool]$OnlyParents,

        [Parameter(Mandatory = $false)]
        [string]$Kind,

        [Parameter(Mandatory = $false)]
        [bool]$DisablePagination,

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

        $ResourceUri = "/web/api/v2.1/tags"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'NameContains' = 'name__contains' }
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

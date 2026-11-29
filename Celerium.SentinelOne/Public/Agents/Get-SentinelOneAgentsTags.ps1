function Get-SentinelOneAgentsTags {
<#
    .SYNOPSIS
        Get the endpoint tags that match the filters

    .DESCRIPTION
        The Get-SentinelOneAgentsTags cmdlet invokes the GET method of the /web/api/v2.1/agents/tags endpoint (Get the endpoint tags that match the filters)

        Get endpoint Tags.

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
        'key', 'value', 'description', 'updatedAt', 'createdBy', 'updatedBy', 'scopePath'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER IncludeParents
        Return tags from parent scope levels

        Default value: False

    .PARAMETER IncludeChildren
        Return tags from children scope levels

        Default value: False

    .PARAMETER Ids
        List of tag IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER KeyContains
        Free-text filter by tag key. Example: "server".

    .PARAMETER Query
        Free text search on fields key, value, description

    .PARAMETER Key
        Tag key

    .PARAMETER Value
        Tag value

    .PARAMETER Description
        Tag description

    .PARAMETER ScopePath
        Scope path

    .PARAMETER CreatedBy
        Created by

    .PARAMETER UpdatedBy
        Updated by

    .PARAMETER ValueContains
        Free-text filter by tag value. Example: "server".

    .PARAMETER IncludeEndpointCounters
        Include endpoint counters

    .PARAMETER IncludeExclusionCounters
        Include exclusion counters

    .PARAMETER IsDecommissioned
        Filter endpoint counts by decommissioned status: [False] for active only, [True] for decommissioned only, [True, False] for both. Example: "True,False".

    .PARAMETER IsUninstalled
        Filter endpoint counts by uninstalled status: [False] for installed only, [True] for uninstalled only, [True, False] for both. Example: "True,False".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAgentsTags

        Returns the result of the /web/api/v2.1/agents/tags endpoint

    .EXAMPLE
        Get-SentinelOneAgentsTags -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/agents/tags endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneAgentsTags -AllResults

        Returns every item from the /web/api/v2.1/agents/tags endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/agents/tags
        Required permissions : Endpoints.view
        Optional permissions : Tag Management.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentsTags.html
#>

    [CmdletBinding()]
    [Alias('Get-S1AgentsTags')]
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
        [ValidateSet('key', 'value', 'description', 'updatedAt', 'createdBy', 'updatedBy', 'scopePath')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeParents,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeChildren,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [Alias('key__contains')]
        [string[]]$KeyContains,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string]$Key,

        [Parameter(Mandatory = $false)]
        [string]$Value,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [string]$ScopePath,

        [Parameter(Mandatory = $false)]
        [string]$CreatedBy,

        [Parameter(Mandatory = $false)]
        [string]$UpdatedBy,

        [Parameter(Mandatory = $false)]
        [Alias('value__contains')]
        [string[]]$ValueContains,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeEndpointCounters,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeExclusionCounters,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsDecommissioned,

        [Parameter(Mandatory = $false)]
        [bool[]]$IsUninstalled,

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

        $ResourceUri = "/web/api/v2.1/agents/tags"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'KeyContains' = 'key__contains'; 'ValueContains' = 'value__contains' }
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

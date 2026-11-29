function Get-SentinelOneRangerEnablement {
<#
    .SYNOPSIS
        Get Self Enablement

    .DESCRIPTION
        The Get-SentinelOneRangerEnablement cmdlet invokes the GET method of the /web/api/v2.1/ranger/enablement endpoint (Get Self Enablement)

        [DEPRECATED] Use the Update Account, Get Account, Get Sites, or the Update Site Add-ons APIs instead.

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
        'siteName', 'activeAgents', 'rangerProEnabled', 'roguesEnabled', 'rangerEnabled'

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

    .PARAMETER Id
        The enablement id. Example: "225494730938493804".

    .PARAMETER ActiveAgents
        The number of non-decommissioned agents in the site

    .PARAMETER RangerProEnabled
        [DEPRECATED]. Use rangerEnabled instead. Network Discovery Pro Enabled true/false

    .PARAMETER RangerEnabled
        Network Discovery Enabled true/false

    .PARAMETER RoguesEnabled
        Unprotected Endpoints Discovery Enabled true/false

    .PARAMETER ActiveAgentsLt
        Agent count (less than)

    .PARAMETER ActiveAgentsLte
        Agent count (less than or equal)

    .PARAMETER ActiveAgentsGt
        Agent count (more than)

    .PARAMETER ActiveAgentsGte
        Agent count (more than or equal)

    .PARAMETER ActiveAgentsBetween
        Agent count (between). Example: "2-8".

    .PARAMETER SiteName
        The site name

    .PARAMETER Ids
        A list of ids to get. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteNameContains
        Free-text filter by site name (supports multiple values)

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRangerEnablement

        Returns the result of the /web/api/v2.1/ranger/enablement endpoint

    .EXAMPLE
        Get-SentinelOneRangerEnablement -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/ranger/enablement endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneRangerEnablement -AllResults

        Returns every item from the /web/api/v2.1/ranger/enablement endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/ranger/enablement
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerEnablement.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RangerEnablement')]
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
        [ValidateSet('siteName', 'activeAgents', 'rangerProEnabled', 'roguesEnabled', 'rangerEnabled')]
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
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [int64]$ActiveAgents,

        [Parameter(Mandatory = $false)]
        [bool]$RangerProEnabled,

        [Parameter(Mandatory = $false)]
        [bool]$RangerEnabled,

        [Parameter(Mandatory = $false)]
        [bool]$RoguesEnabled,

        [Parameter(Mandatory = $false)]
        [Alias('activeAgents__lt')]
        [int64]$ActiveAgentsLt,

        [Parameter(Mandatory = $false)]
        [Alias('activeAgents__lte')]
        [int64]$ActiveAgentsLte,

        [Parameter(Mandatory = $false)]
        [Alias('activeAgents__gt')]
        [int64]$ActiveAgentsGt,

        [Parameter(Mandatory = $false)]
        [Alias('activeAgents__gte')]
        [int64]$ActiveAgentsGte,

        [Parameter(Mandatory = $false)]
        [Alias('activeAgents__between')]
        [string]$ActiveAgentsBetween,

        [Parameter(Mandatory = $false)]
        [string]$SiteName,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [Alias('siteName__contains')]
        [string[]]$SiteNameContains,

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

        $ResourceUri = "/web/api/v2.1/ranger/enablement"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'ActiveAgentsLt' = 'activeAgents__lt'; 'ActiveAgentsLte' = 'activeAgents__lte'; 'ActiveAgentsGt' = 'activeAgents__gt'; 'ActiveAgentsGte' = 'activeAgents__gte'; 'ActiveAgentsBetween' = 'activeAgents__between'; 'SiteNameContains' = 'siteName__contains' }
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

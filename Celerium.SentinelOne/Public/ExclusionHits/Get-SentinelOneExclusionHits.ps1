function Get-SentinelOneExclusionHits {
<#
    .SYNOPSIS
        Get agent exclusion hit details

    .DESCRIPTION
        The Get-SentinelOneExclusionHits cmdlet invokes the GET method of the /web/api/v2.1/exclusion-hits endpoint (Get agent exclusion hit details)

        Returns a paginated list of agent exclusion hit details scoped to the caller's RBAC permissions. Grouping strategy is implicit: one row per (agent, exclusion) pair when fewer than two exclusionIds are supplied; one row per agent (with all matched exclusions listed) when two or more exclusionIds are supplied.

    .PARAMETER AccountIds
        Defines the accountIds value

    .PARAMETER SiteIds
        Defines the siteIds value

    .PARAMETER GroupIds
        Defines the groupIds value

    .PARAMETER AgentId
        Defines the agentId value

    .PARAMETER ExclusionIds
        Defines the exclusionIds value

    .PARAMETER FromDate
        Defines the fromDate value

    .PARAMETER ToDate
        Defines the toDate value

    .PARAMETER Skip
        Defines the skip value

    .PARAMETER Limit
        Defines the limit value

    .PARAMETER SortBy
        Defines the sortBy value

        Allowed values:
        'lastHitTime', 'totalHitCount', 'agentId'

    .PARAMETER SortOrder
        Defines the sortOrder value

        Allowed values:
        'asc', 'desc'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneExclusionHits

        Returns the result of the /web/api/v2.1/exclusion-hits endpoint

    .EXAMPLE
        Get-SentinelOneExclusionHits -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/exclusion-hits endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/exclusion-hits
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ExclusionHits/Get-SentinelOneExclusionHits.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ExclusionHits')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string]$AgentId,

        [Parameter(Mandatory = $false)]
        [string[]]$ExclusionIds,

        [Parameter(Mandatory = $false)]
        [string]$FromDate,

        [Parameter(Mandatory = $false)]
        [string]$ToDate,

        [Parameter(Mandatory = $false)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [ValidateSet('lastHitTime', 'totalHitCount', 'agentId')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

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

        $ResourceUri = "/web/api/v2.1/exclusion-hits"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters
        $MultiValue = @('accountIds', 'siteIds', 'groupIds', 'exclusionIds')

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

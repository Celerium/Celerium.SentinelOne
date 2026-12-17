function Get-SentinelOneExclusionHitsSummary {
<#
    .SYNOPSIS
        Get aggregated exclusion hit summary

    .DESCRIPTION
        The Get-SentinelOneExclusionHitsSummary cmdlet invokes the GET method of the /web/api/v2.1/exclusion-hits/summary endpoint (Get aggregated exclusion hit summary)

    .PARAMETER ExclusionIds
        At least one required

    .PARAMETER AccountIds
        Defines the accountIds value

    .PARAMETER SiteIds
        Defines the siteIds value

    .PARAMETER GroupIds
        Defines the groupIds value

    .PARAMETER AgentId
        Defines the agentId value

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
        Get-SentinelOneExclusionHitsSummary -ExclusionIds '1234567890'

        Returns the result of the /web/api/v2.1/exclusion-hits/summary endpoint

    .EXAMPLE
        Get-SentinelOneExclusionHitsSummary -ExclusionIds '1234567890' -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/exclusion-hits/summary endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/exclusion-hits/summary
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ExclusionHits/Get-SentinelOneExclusionHitsSummary.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ExclusionHitsSummary')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string[]]$ExclusionIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string]$AgentId,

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

        $ResourceUri = "/web/api/v2.1/exclusion-hits/summary"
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

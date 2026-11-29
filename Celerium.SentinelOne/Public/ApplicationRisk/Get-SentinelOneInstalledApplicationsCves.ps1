function Get-SentinelOneInstalledApplicationsCves {
<#
    .SYNOPSIS
        [DEPRECATED] Get CVEs

    .DESCRIPTION
        The Get-SentinelOneInstalledApplicationsCves cmdlet invokes the GET method of the /web/api/v2.1/installed-applications/cves endpoint ([DEPRECATED] Get CVEs)

        Get known CVEs for applications that are installed on endpoints with Application Risk-enabled Agents.
        Application Risk requires Complete SKU. This feature is in EA. To join the EA program, contact your SentinelOne Sales Rep.

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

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
        'id', 'publishedAt', 'agentId', 'applicationId'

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

    .PARAMETER Ids
        Filter by internal CVE IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER CveIds
        Filter by global CVE ids. Example: "CVE-2018-3182,CVE-2018-1087".

    .PARAMETER ApplicationIds
        Filter by application IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER CreatedAtLt
        Created at lesser than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Created at greater than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Created at lesser or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Created at greater or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLt
        Updated at lesser than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGt
        Updated at greater than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        Updated at lesser or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        Updated at greater or equal than. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneInstalledApplicationsCves

        Returns the result of the /web/api/v2.1/installed-applications/cves endpoint

    .EXAMPLE
        Get-SentinelOneInstalledApplicationsCves -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/installed-applications/cves endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneInstalledApplicationsCves -AllResults

        Returns every item from the /web/api/v2.1/installed-applications/cves endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/installed-applications/cves
        Required permissions : Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationRisk/Get-SentinelOneInstalledApplicationsCves.html
#>

    [CmdletBinding()]
    [Alias('Get-S1InstalledApplicationsCves')]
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
        [ValidateSet('id', 'publishedAt', 'agentId', 'applicationId')]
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
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$CveIds,

        [Parameter(Mandatory = $false)]
        [string[]]$ApplicationIds,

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

        $ResourceUri = "/web/api/v2.1/installed-applications/cves"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGte' = 'createdAt__gte'; 'UpdatedAtLt' = 'updatedAt__lt'; 'UpdatedAtGt' = 'updatedAt__gt'; 'UpdatedAtLte' = 'updatedAt__lte'; 'UpdatedAtGte' = 'updatedAt__gte' }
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

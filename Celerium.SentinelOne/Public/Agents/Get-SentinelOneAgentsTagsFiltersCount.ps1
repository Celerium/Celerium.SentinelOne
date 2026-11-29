function Get-SentinelOneAgentsTagsFiltersCount {
<#
    .SYNOPSIS
        Endpoint tags count by Filters

    .DESCRIPTION
        The Get-SentinelOneAgentsTagsFiltersCount cmdlet invokes the GET method of the /web/api/v2.1/agents/tags/filters-count endpoint (Endpoint tags count by Filters)

        Get endpoint Tags filter counts.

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

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAgentsTagsFiltersCount

        Returns the result of the /web/api/v2.1/agents/tags/filters-count endpoint

    .EXAMPLE
        Get-SentinelOneAgentsTagsFiltersCount -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/agents/tags/filters-count endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/agents/tags/filters-count
        Required permissions : Endpoints.view
        Optional permissions : Tag Management.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentsTagsFiltersCount.html
#>

    [CmdletBinding()]
    [Alias('Get-S1AgentsTagsFiltersCount')]
    param (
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
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/agents/tags/filters-count"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'KeyContains' = 'key__contains'; 'ValueContains' = 'value__contains' }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

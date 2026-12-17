function Get-SentinelOneExportRestrictions {
<#
    .SYNOPSIS
        Export Blocklist

    .DESCRIPTION
        The Get-SentinelOneExportRestrictions cmdlet invokes the GET method of the /web/api/v2.1/export/restrictions endpoint (Export Blocklist)

        Get a csv of all the items in the Blocklist that match the filter.
        Note: To see items from the Global Blocklist, make sure "tenant" is "true" and no other scope ID is given.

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

    .PARAMETER Unified
        Unified

    .PARAMETER Value
        Value

    .PARAMETER CreatedAtLt
        Created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Date range for creation time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER UpdatedAtLt
        Updated before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtLte
        Updated before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGt
        Updated after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtGte
        Updated after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAtBetween
        Date range for update time (format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER Query
        A free-text search term, will match applicable attributes

    .PARAMETER Type
        Type. Example: "black_hash".

        Default value: black_hash

        Allowed values:
        'black_hash'

    .PARAMETER OsTypes
        List of Os types to filter by. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER Source
        List sources to filter by. Example: "user".

        Allowed values:
        'user', 'cloud', 'action_from_threat', 'catalog', 'performance_insight'

    .PARAMETER UserIds
        List of user ids to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Recommendations
        List of recommendations to filter by. Example: "Not recommended".

        Allowed values:
        'Not recommended', 'Not allowed', 'NONE', 'duplicated_value_sha1', 'duplicated_value_sha256', 'duplicated_value_sha1_sha256', 'Duplication'

    .PARAMETER ValueContains
        Free-text filter by value

    .PARAMETER DescriptionContains
        Free-text filter by description

    .PARAMETER UserContains
        Free-text filter by user name

    .PARAMETER Types
        Type in. Example: "black_hash".

        Allowed values:
        'black_hash'

    .PARAMETER IncludeParents
        Return filters from parent scope levels (Default: false)

    .PARAMETER IncludeChildren
        Return filters from children scope levels (Default: false)

    .PARAMETER Imported
        Filter by import status: true (imported), false (not imported), or both for multiselect

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneExportRestrictions

        Returns the result of the /web/api/v2.1/export/restrictions endpoint

    .EXAMPLE
        Get-SentinelOneExportRestrictions -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/export/restrictions endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/export/restrictions
        Required permissions : Blacklist.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Get-SentinelOneExportRestrictions.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ExportRestrictions')]
    param (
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
        [bool]$Unified,

        [Parameter(Mandatory = $false)]
        [string]$Value,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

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
        [Alias('updatedAt__lte')]
        [string]$UpdatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gt')]
        [string]$UpdatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__gte')]
        [string]$UpdatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('updatedAt__between')]
        [string]$UpdatedAtBetween,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('black_hash')]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('user', 'cloud', 'action_from_threat', 'catalog', 'performance_insight')]
        [string[]]$Source,

        [Parameter(Mandatory = $false)]
        [string[]]$UserIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Not recommended', 'Not allowed', 'NONE', 'duplicated_value_sha1', 'duplicated_value_sha256', 'duplicated_value_sha1_sha256', 'Duplication')]
        [string[]]$Recommendations,

        [Parameter(Mandatory = $false)]
        [Alias('value__contains')]
        [string[]]$ValueContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [Alias('user__contains')]
        [string[]]$UserContains,

        [Parameter(Mandatory = $false)]
        [ValidateSet('black_hash')]
        [string[]]$Types,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeParents,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeChildren,

        [Parameter(Mandatory = $false)]
        [bool[]]$Imported,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/export/restrictions"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between'; 'UpdatedAtLt' = 'updatedAt__lt'; 'UpdatedAtLte' = 'updatedAt__lte'; 'UpdatedAtGt' = 'updatedAt__gt'; 'UpdatedAtGte' = 'updatedAt__gte'; 'UpdatedAtBetween' = 'updatedAt__between'; 'ValueContains' = 'value__contains'; 'DescriptionContains' = 'description__contains'; 'UserContains' = 'user__contains' }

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

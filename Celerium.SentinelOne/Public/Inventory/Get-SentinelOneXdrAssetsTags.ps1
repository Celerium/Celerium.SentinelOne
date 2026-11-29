function Get-SentinelOneXdrAssetsTags {
<#
    .SYNOPSIS
        Fetch all Unique Tags

    .DESCRIPTION
        The Get-SentinelOneXdrAssetsTags cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/tags endpoint (Fetch all Unique Tags)

        Fetch all tags removing duplicates

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor".

    .PARAMETER IncludeParent
        Include parent

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER SortOrder
        Sort direction

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Query
        Query

    .PARAMETER Source
        The source that tag belongs to

        Allowed values:
        'System', 'ThirdParty', 'User'

    .PARAMETER Limit
        Limit number of returned items (1-1000)

        Default value: 10

    .PARAMETER ReadOnly
        Read only

    .PARAMETER Category
        The category that each resource belongs to

        Allowed values:
        'All', 'Account', 'AI ML', 'Application Integration', 'Cloud Application', 'Code', 'Container', 'Data Analysis', 'Data Store', 'Developer Tool', 'Device', 'Function', 'Identity', 'Secrets', 'Server', 'Storage', 'Network', 'Governance', 'Workstation'

    .PARAMETER KeyContains
        Free-text filter by tag key

    .PARAMETER ValueContains
        Free-text filter by tag value

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items.

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER SortBy
        The column to sort the results by.

        Allowed values:
        'id', 'key', 'value', 'source', 'readOnly', 'reserved'

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrAssetsTags

        Returns the result of the /web/api/v2.1/xdr/assets/tags endpoint

    .EXAMPLE
        Get-SentinelOneXdrAssetsTags -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/xdr/assets/tags endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneXdrAssetsTags -AllResults

        Returns every item from the /web/api/v2.1/xdr/assets/tags endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/assets/tags
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsTags.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrAssetsTags')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 10000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeParent,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('System', 'ThirdParty', 'User')]
        [string[]]$Source,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [bool]$ReadOnly,

        [Parameter(Mandatory = $false)]
        [ValidateSet('All', 'Account', 'AI ML', 'Application Integration', 'Cloud Application', 'Code', 'Container', 'Data Analysis', 'Data Store', 'Developer Tool', 'Device', 'Function', 'Identity', 'Secrets', 'Server', 'Storage', 'Network', 'Governance', 'Workstation')]
        [string[]]$Category,

        [Parameter(Mandatory = $false)]
        [Alias('key__contains')]
        [string[]]$KeyContains,

        [Parameter(Mandatory = $false)]
        [Alias('value__contains')]
        [string[]]$ValueContains,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'key', 'value', 'source', 'readOnly', 'reserved')]
        [string]$SortBy,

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

        $ResourceUri = "/web/api/v2.1/xdr/assets/tags"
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

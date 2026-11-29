function Get-SentinelOneXdrAssetsTagsFiltersCount {
<#
    .SYNOPSIS
        Get asset tags filters count

    .DESCRIPTION
        The Get-SentinelOneXdrAssetsTagsFiltersCount cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/tags/filters-count endpoint (Get asset tags filters count)

        Get asset tags filters count

    .PARAMETER IncludeParent
        Include parent

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Query
        Query

    .PARAMETER Source
        The source that tag belongs to

        Allowed values:
        'System', 'ThirdParty', 'User'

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

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrAssetsTagsFiltersCount

        Returns the result of the /web/api/v2.1/xdr/assets/tags/filters-count endpoint

    .EXAMPLE
        Get-SentinelOneXdrAssetsTagsFiltersCount -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/xdr/assets/tags/filters-count endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/assets/tags/filters-count
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsTagsFiltersCount.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrAssetsTagsFiltersCount')]
    param (
        [Parameter(Mandatory = $false)]
        [bool]$IncludeParent,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('System', 'ThirdParty', 'User')]
        [string[]]$Source,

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
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/xdr/assets/tags/filters-count"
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

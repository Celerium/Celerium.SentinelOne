function Get-SentinelOneXdrAssetsTagsRules {
<#
    .SYNOPSIS
        Get all tags rules

    .DESCRIPTION
        The Get-SentinelOneXdrAssetsTagsRules cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/tags/rules endpoint (Get all tags rules)

        Get all tags rules

    .PARAMETER CreatedByEmail
        Filter by created by emails of the tag rules.

    .PARAMETER TagIds
        The list of tag identifiers that the rule is associated with.

    .PARAMETER SortOrder
        Sort direction

        Allowed values:
        'asc', 'desc'

    .PARAMETER CreatedByEmailNin
        Negative filter by created by emails of the tag rules.

    .PARAMETER Status
        Status

        Allowed values:
        'enabled', 'disabled'

    .PARAMETER Name
        Filter by names of the tag rules.

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER UpdatedByEmailNin
        Negative filter by updated by emails of the tag rules.

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Limit
        Limit number of returned items (1-1000)

        Default value: 10

    .PARAMETER Description
        Filter by description of the tag rules.

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor".

    .PARAMETER NameNin
        Negative filter by names of the tag rules.

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER DescriptionNin
        Negative filter by descriptions of the tag rules.

    .PARAMETER UpdatedByEmail
        Filter by updated by emails of the tag rules.

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Ids
        The list of tag rule ID identifiers.

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items.

    .PARAMETER SortBy
        The column to sort the results by.

        Allowed values:
        'id', 'name', 'status', 'createdBy', 'createdByEmail', 'createdAt', 'updatedBy', 'updatedByEmail', 'updatedAt'

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrAssetsTagsRules

        Returns the result of the /web/api/v2.1/xdr/assets/tags/rules endpoint

    .EXAMPLE
        Get-SentinelOneXdrAssetsTagsRules -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/xdr/assets/tags/rules endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneXdrAssetsTagsRules -AllResults

        Returns every item from the /web/api/v2.1/xdr/assets/tags/rules endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/assets/tags/rules
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Tags/Get-SentinelOneXdrAssetsTagsRules.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrAssetsTagsRules')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$CreatedByEmail,

        [Parameter(Mandatory = $false)]
        [string[]]$TagIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [Alias('createdByEmail__nin')]
        [string[]]$CreatedByEmailNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('enabled', 'disabled')]
        [string]$Status,

        [Parameter(Mandatory = $false)]
        [string[]]$Name,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [Alias('updatedByEmail__nin')]
        [string[]]$UpdatedByEmailNin,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string[]]$Description,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [Alias('name__nin')]
        [string[]]$NameNin,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [Alias('description__nin')]
        [string[]]$DescriptionNin,

        [Parameter(Mandatory = $false)]
        [string[]]$UpdatedByEmail,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'name', 'status', 'createdBy', 'createdByEmail', 'createdAt', 'updatedBy', 'updatedByEmail', 'updatedAt')]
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

        $ResourceUri = "/web/api/v2.1/xdr/assets/tags/rules"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'CreatedByEmailNin' = 'createdByEmail__nin'; 'UpdatedByEmailNin' = 'updatedByEmail__nin'; 'NameNin' = 'name__nin'; 'DescriptionNin' = 'description__nin' }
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

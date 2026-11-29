function Set-SentinelOneXdrAssetsTagsRulesTest {
<#
    .SYNOPSIS
        Check how many assets this tag rule matches

    .DESCRIPTION
        The Set-SentinelOneXdrAssetsTagsRulesTest cmdlet invokes the POST method of the /web/api/v2.1/xdr/assets/tags/rules/test endpoint (Check how many assets this tag rule matches)

        Check how many assets this tag rule matches

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor".

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER SortOrder
        Sort direction

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Limit
        Limit number of returned items (1-1000)

        Default value: 10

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
        's1UpdatedAt', 'name'

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - accountId (string) - The account ID of the tag rule.
        - conditions (object)
            Properties: operand, properties
        - createdAt (string) - The date and time when the tag rule was created.
        - createdByEmail (string) - The email of the user who created the tag rule.
        - createdById (string) - The ID of the user who created the tag rule.
        - description (string) - The description of the tag rule.
        - excludedAssets (array) - The list of excluded asset IDs.
        - id (string) - The ID of the tag rule.
        - mgmtId (string) - The management ID of the tag rule.
        - name (string) - The name of the tag rule.
        - scopes (object)
            Properties: scopeIds, scopeType
        - siteId (string) - The site ID of the tag rule.
        - status (string) - The status of the tag rule (enabled or disabled).
        - tags (array) - The list of tags associated with the rule.
        - updatedAt (string) - The date and time when the tag rule was last updated.
        - updatedByEmail (string) - The email of the user who last updated the tag rule.
        - updatedById (string) - The ID of the user who last updated the tag rule.

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrAssetsTagsRulesTest -WhatIf

        Shows the POST request to the /web/api/v2.1/xdr/assets/tags/rules/test endpoint without sending it

    .EXAMPLE
        Set-SentinelOneXdrAssetsTagsRulesTest -AllResults

        Returns every item from the /web/api/v2.1/xdr/assets/tags/rules/test endpoint by following the pagination cursor

    .NOTES
        Endpoint : POST /web/api/v2.1/xdr/assets/tags/rules/test
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Tags/Set-SentinelOneXdrAssetsTagsRulesTest.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrAssetsTagsRulesTest')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 10000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('s1UpdatedAt', 'name')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [object]$Data,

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

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/xdr/assets/tags/rules/test"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

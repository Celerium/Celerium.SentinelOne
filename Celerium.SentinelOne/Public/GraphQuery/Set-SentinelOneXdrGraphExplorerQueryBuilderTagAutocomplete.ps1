function Set-SentinelOneXdrGraphExplorerQueryBuilderTagAutocomplete {
<#
    .SYNOPSIS
        Tag Auto Complete

    .DESCRIPTION
        The Set-SentinelOneXdrGraphExplorerQueryBuilderTagAutocomplete cmdlet invokes the POST method of the /web/api/v2.1/xdr/graph-explorer/query/builder/tag/autocomplete endpoint (Tag Auto Complete)

        Use this command to get tag keys or values. When you send this command with input value and field name either 'key' or 'value', it returns auto-complete suggestions for the field.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Field
        Search in keys or values

        Allowed values:
        'key', 'value'

    .PARAMETER Ids
        List of asset type ids

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Version
        Version

    .PARAMETER Value
        Search term value

    .PARAMETER Limit
        Limit number of returned items

    .PARAMETER SubCategoriesIds
        List of subCategory ids

    .PARAMETER CategoryIds
        List of category ids

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrGraphExplorerQueryBuilderTagAutocomplete -Field 'key' -WhatIf

        Shows the POST request to the /web/api/v2.1/xdr/graph-explorer/query/builder/tag/autocomplete endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/xdr/graph-explorer/query/builder/tag/autocomplete
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Set-SentinelOneXdrGraphExplorerQueryBuilderTagAutocomplete.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrGraphExplorerQueryBuilderTagAutocomplete')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('key', 'value')]
        [string]$Field,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Version,

        [Parameter(Mandatory = $false)]
        [string]$Value,

        [Parameter(Mandatory = $false)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string[]]$SubCategoriesIds,

        [Parameter(Mandatory = $false)]
        [string[]]$CategoryIds,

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

        $ResourceUri = "/web/api/v2.1/xdr/graph-explorer/query/builder/tag/autocomplete"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

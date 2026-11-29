function Get-SentinelOneXdrAssetsCategories {
<#
    .SYNOPSIS
        Categories and counts

    .DESCRIPTION
        The Get-SentinelOneXdrAssetsCategories cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/categories endpoint (Categories and counts)

        Get inventory categories and their asset counts

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrAssetsCategories

        Returns the result of the /web/api/v2.1/xdr/assets/categories endpoint

    .EXAMPLE
        Get-SentinelOneXdrAssetsCategories -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/xdr/assets/categories endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/assets/categories
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsCategories.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrAssetsCategories')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/xdr/assets/categories"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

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

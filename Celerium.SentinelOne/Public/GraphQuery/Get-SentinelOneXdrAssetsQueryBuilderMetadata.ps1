function Get-SentinelOneXdrAssetsQueryBuilderMetadata {
<#
    .SYNOPSIS
        Get Graph Query Builder Initial Metadata

    .DESCRIPTION
        The Get-SentinelOneXdrAssetsQueryBuilderMetadata cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/query/builder/metadata endpoint (Get Graph Query Builder Initial Metadata)

        Get graph query builder initial metadata

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrAssetsQueryBuilderMetadata

        Returns the result of the /web/api/v2.1/xdr/assets/query/builder/metadata endpoint

    .EXAMPLE
        Get-SentinelOneXdrAssetsQueryBuilderMetadata -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/xdr/assets/query/builder/metadata endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/assets/query/builder/metadata
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/GraphQuery/Get-SentinelOneXdrAssetsQueryBuilderMetadata.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrAssetsQueryBuilderMetadata')]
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

        $ResourceUri = "/web/api/v2.1/xdr/assets/query/builder/metadata"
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

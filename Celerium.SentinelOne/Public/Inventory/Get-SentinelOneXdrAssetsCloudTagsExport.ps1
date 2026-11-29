function Get-SentinelOneXdrAssetsCloudTagsExport {
<#
    .SYNOPSIS
        Export Cloud Tags to CSV or JSON

    .DESCRIPTION
        The Get-SentinelOneXdrAssetsCloudTagsExport cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/cloud-tags/export endpoint (Export Cloud Tags to CSV or JSON)

        Returns the tags for given id in a CSV or JSON format

    .PARAMETER ExportFormat
        Export format

        Allowed values:
        'csv', 'json'

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER Id
        List of resource ids to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrAssetsCloudTagsExport -ExportFormat 'csv'

        Returns the result of the /web/api/v2.1/xdr/assets/cloud-tags/export endpoint

    .EXAMPLE
        Get-SentinelOneXdrAssetsCloudTagsExport -ExportFormat 'csv' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/xdr/assets/cloud-tags/export endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/assets/cloud-tags/export
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsCloudTagsExport.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrAssetsCloudTagsExport')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('csv', 'json')]
        [string]$ExportFormat,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Id,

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

        $ResourceUri = "/web/api/v2.1/xdr/assets/cloud-tags/export"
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

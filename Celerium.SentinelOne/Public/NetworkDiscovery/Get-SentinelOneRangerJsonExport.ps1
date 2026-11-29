function Get-SentinelOneRangerJsonExport {
<#
    .SYNOPSIS
        Export JSON Raw Data

    .DESCRIPTION
        The Get-SentinelOneRangerJsonExport cmdlet invokes the GET method of the /web/api/v2.1/ranger/{inventory_id}/json/export endpoint (Export JSON Raw Data)

        Export the raw data for one device, by its ID in the Device Inventory Data. To get the ID, run ranger/table-view (see Get Network Discovery Table). Use this command to get data for Support.

    .PARAMETER InventoryId
        Inventory ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRangerJsonExport -InventoryId '1234567890'

        Returns the result of the /web/api/v2.1/ranger/{inventory_id}/json/export endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/ranger/{inventory_id}/json/export
        Required permissions : Ranger.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerJsonExport.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RangerJsonExport')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'inventory_id')]
        [ValidateNotNullOrEmpty()]
        [string]$InventoryId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/ranger/$([System.Uri]::EscapeDataString($InventoryId))/json/export"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'InventoryId'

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

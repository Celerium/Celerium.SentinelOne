function Get-SentinelOneRangerJson {
<#
    .SYNOPSIS
        JSON Raw Data

    .DESCRIPTION
        The Get-SentinelOneRangerJson cmdlet invokes the GET method of the /web/api/v2.1/ranger/{inventory_id}/json endpoint (JSON Raw Data)

        Get a json string with the Network Discovery data for one device, by ID in the Device Inventory Data.

    .PARAMETER InventoryId
        Inventory ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRangerJson -InventoryId '1234567890'

        Returns the result of the /web/api/v2.1/ranger/{inventory_id}/json endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/ranger/{inventory_id}/json
        Required permissions : Ranger.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerJson.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RangerJson')]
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

        $ResourceUri = "/web/api/v2.1/ranger/$([System.Uri]::EscapeDataString($InventoryId))/json"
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

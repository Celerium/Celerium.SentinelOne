function Get-SentinelOneApplicationManagementInventoryEndpointsExportCsv {
<#
    .SYNOPSIS
        Inventory Endpoints Data Export

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementInventoryEndpointsExportCsv cmdlet invokes the GET method of the /web/api/v2.1/application-management/inventory/endpoints/export/csv endpoint (Inventory Endpoints Data Export)

        Export application inventory endpoints data to CSV.

    .PARAMETER ApplicationName
        Name

    .PARAMETER ApplicationVendor
        Vendor

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER DetectionDateGte
        Application detection date after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER AccountIds
        Single Account ID to filter by. Example: "225494730938493804".

    .PARAMETER CsvDelimiter
        "Optionally specify character to be used as CSV delimiter. Defaults to ",". Example: ",".

        Allowed values:
        ',', ';'

    .PARAMETER EndpointUuidContains
        Free-text filter by endpoint uuid (supports multiple values)

    .PARAMETER OsVersions
        Included OS versions

    .PARAMETER DetectionDateLt
        Application detection date before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DetectionDateGt
        Application detection date after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER DetectionDateBetween
        Date range for application detection date(format: <from_timestamp>-<to_timestamp>, inclusive). Example: "1514978890136-1514978650130".

    .PARAMETER DetectionDateLte
        Application detection date before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER Versions
        Included application versions

    .PARAMETER EndpointNameContains
        Free-text filter by endpoint name (supports multiple values). Example: "Office,Test".

    .PARAMETER OsArchitectures
        Included OS architectures

    .PARAMETER GroupIds
        Single Group ID to filter by. Example: "225494730938493804".

    .PARAMETER OsTypes
        Included OS types

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementInventoryEndpointsExportCsv -ApplicationName 'Example' -ApplicationVendor 'Example'

        Returns the result of the /web/api/v2.1/application-management/inventory/endpoints/export/csv endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementInventoryEndpointsExportCsv -ApplicationName 'Example' -ApplicationVendor 'Example' -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/application-management/inventory/endpoints/export/csv endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/inventory/endpoints/export/csv
        Required permissions : Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementInventoryEndpointsExportCsv.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementInventoryEndpointsExportCsv')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ApplicationName,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ApplicationVendor,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__gte')]
        [datetime]$DetectionDateGte,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet(',', ';')]
        [string]$CsvDelimiter,

        [Parameter(Mandatory = $false)]
        [Alias('endpointUuid__contains')]
        [string[]]$EndpointUuidContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OsVersions,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__lt')]
        [datetime]$DetectionDateLt,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__gt')]
        [datetime]$DetectionDateGt,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__between')]
        [string]$DetectionDateBetween,

        [Parameter(Mandatory = $false)]
        [Alias('detectionDate__lte')]
        [datetime]$DetectionDateLte,

        [Parameter(Mandatory = $false)]
        [string[]]$Versions,

        [Parameter(Mandatory = $false)]
        [Alias('endpointName__contains')]
        [string[]]$EndpointNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$OsArchitectures,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/application-management/inventory/endpoints/export/csv"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'DetectionDateGte' = 'detectionDate__gte'; 'EndpointUuidContains' = 'endpointUuid__contains'; 'DetectionDateLt' = 'detectionDate__lt'; 'DetectionDateGt' = 'detectionDate__gt'; 'DetectionDateBetween' = 'detectionDate__between'; 'DetectionDateLte' = 'detectionDate__lte'; 'EndpointNameContains' = 'endpointName__contains' }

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

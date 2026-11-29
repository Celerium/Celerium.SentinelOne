function Get-SentinelOneApplicationManagementInventoryExportCsv {
<#
    .SYNOPSIS
        Inventory Data Export

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementInventoryExportCsv cmdlet invokes the GET method of the /web/api/v2.1/application-management/inventory/export/csv endpoint (Inventory Data Export)

        Export application inventory data to CSV.

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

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

    .PARAMETER Vendors
        Included vendors. Example: "Microsoft,Apple".

    .PARAMETER OsVersionContains
        Free-text filter by os version (supports multiple values). Example: "Windows 7 ServicePack1".

    .PARAMETER EndpointNameContains
        Free-text filter by endpoint name (supports multiple values). Example: "Office,Test".

    .PARAMETER NameContains
        Free-text filter by application name (supports multiple values). Example: "Office,Test".

    .PARAMETER VendorContains
        Free-text filter by vendor (supports multiple values). Example: "Microsoft,Apple".

    .PARAMETER OsArchitectures
        Included OS architectures

    .PARAMETER GroupIds
        Single Group ID to filter by. Example: "225494730938493804".

    .PARAMETER OsTypes
        Included OS types

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementInventoryExportCsv

        Returns the result of the /web/api/v2.1/application-management/inventory/export/csv endpoint

    .EXAMPLE
        Get-SentinelOneApplicationManagementInventoryExportCsv -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/application-management/inventory/export/csv endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/inventory/export/csv
        Required permissions : Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementInventoryExportCsv.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementInventoryExportCsv')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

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
        [string[]]$Vendors,

        [Parameter(Mandatory = $false)]
        [Alias('osVersion__contains')]
        [string[]]$OsVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('endpointName__contains')]
        [string[]]$EndpointNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('vendor__contains')]
        [string[]]$VendorContains,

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

        $ResourceUri = "/web/api/v2.1/application-management/inventory/export/csv"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'EndpointUuidContains' = 'endpointUuid__contains'; 'OsVersionContains' = 'osVersion__contains'; 'EndpointNameContains' = 'endpointName__contains'; 'NameContains' = 'name__contains'; 'VendorContains' = 'vendor__contains' }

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

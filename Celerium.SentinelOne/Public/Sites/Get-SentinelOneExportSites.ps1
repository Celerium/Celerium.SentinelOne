function Get-SentinelOneExportSites {
<#
    .SYNOPSIS
        Export Sites

    .DESCRIPTION
        The Get-SentinelOneExportSites cmdlet invokes the GET method of the /web/api/v2.1/export/sites endpoint (Export Sites)

        Export Sites data to a CSV, for Sites that match the filter.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Query
        Full text search for fields: name, account_name, description. (Note: on single-account consoles account name will not be matched)

    .PARAMETER Name
        Name. Example: "My Site".

    .PARAMETER IsDefault
        Is default

    .PARAMETER HealthStatus
        Health status

    .PARAMETER SiteType
        Site type. Example: "Trial".

        Allowed values:
        'Trial', 'Paid'

    .PARAMETER Expiration
        Expiration. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER TotalLicenses
        Total licenses

    .PARAMETER ActiveLicenses
        Active licenses

    .PARAMETER ExternalId
        Id in a CRM external system

    .PARAMETER Description
        The description for the Site

    .PARAMETER CreatedAt
        Timestamp of site creation. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER UpdatedAt
        Timestamp of last update. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER State
        Site state. Example: "active".

        Allowed values:
        'active', 'expired', 'deleted'

    .PARAMETER States
        List of states to filter

    .PARAMETER StatesNin
        List of states to not filter

    .PARAMETER Suite
        [DEPRECATED] Use sku instead. Example: "Core".

        Allowed values:
        'Core', 'Control', 'Complete'

    .PARAMETER Features
        If sent return only sites that support this features. Example: "firewall-control".

        Allowed values:
        'firewall-control', 'device-control', 'ioc'

    .PARAMETER Sku
        Sku. Example: "core".

    .PARAMETER Module
        Module. Example: "star,rso".

    .PARAMETER AccountId
        Account id. Example: "225494730938493804".

    .PARAMETER AdminOnly
        [DEPRECATED] Show sites the user has Admin privileges to

    .PARAMETER AvailableMoveSites
        Only return sites the user can move agents to

    .PARAMETER RegistrationToken
        Registration token. Example: "eyJ1cmwiOiAiaHR0cHM6Ly9jb25zb2xlLnNlbnRpbmVsb25lLm5ldCIsICJzaXRlX2tleSI6ICIwNzhkYjliMWUyOTA1Y2NhIn0=".

    .PARAMETER AccountNameContains
        Free-text filter by account name (supports multiple values)

    .PARAMETER NameContains
        Free-text filter by site name (supports multiple values)

    .PARAMETER DescriptionContains
        Free-text filter by site description (supports multiple values)

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneExportSites

        Returns the result of the /web/api/v2.1/export/sites endpoint

    .EXAMPLE
        Get-SentinelOneExportSites -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/export/sites endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/export/sites
        Required permissions : Sites.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Sites/Get-SentinelOneExportSites.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ExportSites')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [bool]$IsDefault,

        [Parameter(Mandatory = $false)]
        [bool]$HealthStatus,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Trial', 'Paid')]
        [string]$SiteType,

        [Parameter(Mandatory = $false)]
        [string]$Expiration,

        [Parameter(Mandatory = $false)]
        [int64]$TotalLicenses,

        [Parameter(Mandatory = $false)]
        [int64]$ActiveLicenses,

        [Parameter(Mandatory = $false)]
        [string]$ExternalId,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [string]$CreatedAt,

        [Parameter(Mandatory = $false)]
        [string]$UpdatedAt,

        [Parameter(Mandatory = $false)]
        [ValidateSet('active', 'expired', 'deleted')]
        [string]$State,

        [Parameter(Mandatory = $false)]
        [string[]]$States,

        [Parameter(Mandatory = $false)]
        [string[]]$StatesNin,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Core', 'Control', 'Complete')]
        [string]$Suite,

        [Parameter(Mandatory = $false)]
        [ValidateSet('firewall-control', 'device-control', 'ioc')]
        [string[]]$Features,

        [Parameter(Mandatory = $false)]
        [string]$Sku,

        [Parameter(Mandatory = $false)]
        [string]$Module,

        [Parameter(Mandatory = $false)]
        [string]$AccountId,

        [Parameter(Mandatory = $false)]
        [bool]$AdminOnly,

        [Parameter(Mandatory = $false)]
        [bool]$AvailableMoveSites,

        [Parameter(Mandatory = $false)]
        [string]$RegistrationToken,

        [Parameter(Mandatory = $false)]
        [Alias('accountName__contains')]
        [string[]]$AccountNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string[]]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/export/sites"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'AccountNameContains' = 'accountName__contains'; 'NameContains' = 'name__contains'; 'DescriptionContains' = 'description__contains' }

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

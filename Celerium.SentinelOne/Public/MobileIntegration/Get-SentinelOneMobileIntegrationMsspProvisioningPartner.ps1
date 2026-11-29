function Get-SentinelOneMobileIntegrationMsspProvisioningPartner {
<#
    .SYNOPSIS
        Provision - Get MSSP partner with admin user

    .DESCRIPTION
        The Get-SentinelOneMobileIntegrationMsspProvisioningPartner cmdlet invokes the GET method of the /web/api/v2.1/mobile-integration/mssp-provisioning/partner endpoint (Provision - Get MSSP partner with admin user)

        Gets MSSP partner with the first admin user by scope

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneMobileIntegrationMsspProvisioningPartner

        Returns the result of the /web/api/v2.1/mobile-integration/mssp-provisioning/partner endpoint

    .EXAMPLE
        Get-SentinelOneMobileIntegrationMsspProvisioningPartner -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/mobile-integration/mssp-provisioning/partner endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/mobile-integration/mssp-provisioning/partner
        Required permissions : Mobile Integrations.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Get-SentinelOneMobileIntegrationMsspProvisioningPartner.html
#>

    [CmdletBinding()]
    [Alias('Get-S1MobileIntegrationMsspProvisioningPartner')]
    param (
        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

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

        $ResourceUri = "/web/api/v2.1/mobile-integration/mssp-provisioning/partner"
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

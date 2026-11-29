function Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant {
<#
    .SYNOPSIS
        Provision - Check if tenant can be provisioned

    .DESCRIPTION
        The Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant cmdlet invokes the GET method of the /web/api/v2.1/mobile-integration/provisioning/can-provision-tenant endpoint (Provision - Check if tenant can be provisioned)

        Checks if tenant can be provisioned by scope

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
        Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant

        Returns the result of the /web/api/v2.1/mobile-integration/provisioning/can-provision-tenant endpoint

    .EXAMPLE
        Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/mobile-integration/provisioning/can-provision-tenant endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/mobile-integration/provisioning/can-provision-tenant
        Required permissions : Mobile Integrations.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Get-SentinelOneMobileIntegrationProvisioningCanProvisionTenant.html
#>

    [CmdletBinding()]
    [Alias('Get-S1MobileIntegrationProvisioningCanProvisionTenant')]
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

        $ResourceUri = "/web/api/v2.1/mobile-integration/provisioning/can-provision-tenant"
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

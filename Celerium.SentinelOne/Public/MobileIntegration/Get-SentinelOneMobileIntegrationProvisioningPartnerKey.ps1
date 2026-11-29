function Get-SentinelOneMobileIntegrationProvisioningPartnerKey {
<#
    .SYNOPSIS
        Provision - Get MSSP partner key

    .DESCRIPTION
        The Get-SentinelOneMobileIntegrationProvisioningPartnerKey cmdlet invokes the GET method of the /web/api/v2.1/mobile-integration/provisioning/partner-key endpoint (Provision - Get MSSP partner key)

        Gets MSSP partner key by scope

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
        Get-SentinelOneMobileIntegrationProvisioningPartnerKey

        Returns the result of the /web/api/v2.1/mobile-integration/provisioning/partner-key endpoint

    .EXAMPLE
        Get-SentinelOneMobileIntegrationProvisioningPartnerKey -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/mobile-integration/provisioning/partner-key endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/mobile-integration/provisioning/partner-key
        Required permissions : Mobile Integrations.view

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Get-SentinelOneMobileIntegrationProvisioningPartnerKey.html
#>

    [CmdletBinding()]
    [Alias('Get-S1MobileIntegrationProvisioningPartnerKey')]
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

        $ResourceUri = "/web/api/v2.1/mobile-integration/provisioning/partner-key"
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

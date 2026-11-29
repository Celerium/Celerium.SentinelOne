function Set-SentinelOneMobileIntegrationProvisioningTenant {
<#
    .SYNOPSIS
        Provision - Provision tenant with admin user

    .DESCRIPTION
        The Set-SentinelOneMobileIntegrationProvisioningTenant cmdlet invokes the POST method of the /web/api/v2.1/mobile-integration/provisioning/tenant endpoint (Provision - Provision tenant with admin user)

        Provision a new tenant and create an admin user for the tenant account

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: adminEmail, adminFirstName, adminLastName, adminNotificationEmail
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneMobileIntegrationProvisioningTenant -WhatIf

        Shows the POST request to the /web/api/v2.1/mobile-integration/provisioning/tenant endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/mobile-integration/provisioning/tenant
        Required permissions : Mobile Integrations.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Set-SentinelOneMobileIntegrationProvisioningTenant.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1MobileIntegrationProvisioningTenant')]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/mobile-integration/provisioning/tenant"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

function Set-SentinelOneMobileIntegrationMsspProvisioningPartner {
<#
    .SYNOPSIS
        Provision - Provision MSSP partner with admin user

    .DESCRIPTION
        The Set-SentinelOneMobileIntegrationMsspProvisioningPartner cmdlet invokes the POST method of the /web/api/v2.1/mobile-integration/mssp-provisioning/partner endpoint (Provision - Provision MSSP partner with admin user)

        Provision a new MSSP partner and create an admin user for the partner account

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
        Set-SentinelOneMobileIntegrationMsspProvisioningPartner -WhatIf

        Shows the POST request to the /web/api/v2.1/mobile-integration/mssp-provisioning/partner endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/mobile-integration/mssp-provisioning/partner
        Required permissions : Mobile Integrations.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Set-SentinelOneMobileIntegrationMsspProvisioningPartner.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1MobileIntegrationMsspProvisioningPartner')]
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

        $ResourceUri = "/web/api/v2.1/mobile-integration/mssp-provisioning/partner"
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

function Set-SentinelOneMobileIntegrationProvisioningPartnerKeyPut {
<#
    .SYNOPSIS
        Provision - Update MSSP partner key

    .DESCRIPTION
        The Set-SentinelOneMobileIntegrationProvisioningPartnerKeyPut cmdlet invokes the PUT method of the /web/api/v2.1/mobile-integration/provisioning/partner-key endpoint (Provision - Update MSSP partner key)

        Updates MSSP partner key - client ID and secret - for future customer provisioning.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: clientId, secret
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneMobileIntegrationProvisioningPartnerKeyPut -WhatIf

        Shows the PUT request to the /web/api/v2.1/mobile-integration/provisioning/partner-key endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/mobile-integration/provisioning/partner-key
        Required permissions : Mobile Integrations.manage

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Set-SentinelOneMobileIntegrationProvisioningPartnerKeyPut.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1MobileIntegrationProvisioningPartnerKeyPut')]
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

        $ResourceUri = "/web/api/v2.1/mobile-integration/provisioning/partner-key"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

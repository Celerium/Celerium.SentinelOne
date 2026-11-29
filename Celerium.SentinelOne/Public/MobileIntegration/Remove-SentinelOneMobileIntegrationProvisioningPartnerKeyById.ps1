function Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById {
<#
    .SYNOPSIS
        Deletes MSSP partner key by client ID

    .DESCRIPTION
        The Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById cmdlet invokes the DELETE method of the /web/api/v2.1/mobile-integration/provisioning/partner-key/{client_id} endpoint (Deletes MSSP partner key by client ID)

        Provision - Delete MSSP partner key

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ClientId
        Client id

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById -ClientId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/mobile-integration/provisioning/partner-key/{client_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/mobile-integration/provisioning/partner-key/{client_id}
        Required permissions : Mobile Integrations.manage

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Remove-SentinelOneMobileIntegrationProvisioningPartnerKeyById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1MobileIntegrationProvisioningPartnerKeyById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'client_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ClientId,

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

        $ResourceUri = "/web/api/v2.1/mobile-integration/provisioning/partner-key/$([System.Uri]::EscapeDataString($ClientId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ClientId', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

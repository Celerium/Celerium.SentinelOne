function Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport {
<#
    .SYNOPSIS
        Import custom integration

    .DESCRIPTION
        The Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport cmdlet invokes the POST method of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import endpoint (Import custom integration)

        Import a custom integration that has been previously exported.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object)
            Properties: actions, auth_form_metadata, default_connection_data, description, logo, product_key, product_name, state, vendor_key, vendor_logo, vendor_name
        - filter (object)
            Properties: type, value

    .PARAMETER GroupIds
        Defines the groupIds value

    .PARAMETER SiteIds
        Defines the siteIds value

    .PARAMETER AccountIds
        Defines the accountIds value

    .PARAMETER Cicdschema
        Defines the cicdschema value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import
        Required permissions : Hyper Automate.customIntegrationsCreate

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateCustomIntegrationImportExportImport.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1HyperAutomateCustomIntegrationImportExportImport')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [string]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Cicdschema,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $RequestHeaders = @{}
        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Cicdschema', 'Data'
        if ($PSBoundParameters.ContainsKey('Cicdschema')) { $RequestHeaders['cicdschema'] = $Cicdschema }
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

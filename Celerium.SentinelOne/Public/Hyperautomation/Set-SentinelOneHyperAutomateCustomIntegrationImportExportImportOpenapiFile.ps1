function Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile {
<#
    .SYNOPSIS
        Import custom integration from OpenAPI/Swagger spec file

    .DESCRIPTION
        The Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile cmdlet invokes the POST method of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import/openapi/file endpoint (Import custom integration from OpenAPI/Swagger spec file)

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (string)
        - file (string)
        - filter (string)

    .PARAMETER Cicdschema
        Defines the cicdschema value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import/openapi/file endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import/openapi/file
        Required permissions : Hyper Automate.customIntegrationsCreate

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateCustomIntegrationImportExportImportOpenapiFile.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1HyperAutomateCustomIntegrationImportExportImportOpenapiFile')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data,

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

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/import/openapi/file"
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

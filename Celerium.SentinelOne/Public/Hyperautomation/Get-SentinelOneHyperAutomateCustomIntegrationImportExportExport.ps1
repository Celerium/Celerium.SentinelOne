function Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport {
<#
    .SYNOPSIS
        Batch export custom custom integrations

    .DESCRIPTION
        The Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export endpoint (Batch export custom custom integrations)

    .PARAMETER CustomIntegrationIds
        Defines the custom_integration_ids value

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
        Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport -CustomIntegrationIds '1234567890'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export endpoint

    .EXAMPLE
        Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport -CustomIntegrationIds '1234567890' -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export
        Required permissions : Hyper Automate.customIntegrationsEdit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateCustomIntegrationImportExportExport.html
#>

    [CmdletBinding()]
    [Alias('Get-S1HyperAutomateCustomIntegrationImportExportExport')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [Alias('custom_integration_ids')]
        [string]$CustomIntegrationIds,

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

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Cicdschema' -NameMap @{ 'CustomIntegrationIds' = 'custom_integration_ids' }
        if ($PSBoundParameters.ContainsKey('Cicdschema')) { $RequestHeaders['cicdschema'] = $Cicdschema }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

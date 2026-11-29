function Get-SentinelOneHyperAutomateCustomIntegrationImportExportExportById {
<#
    .SYNOPSIS
        Export custom integration

    .DESCRIPTION
        The Get-SentinelOneHyperAutomateCustomIntegrationImportExportExportById cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export/{custom_integration_id} endpoint (Export custom integration)

        Export a specific custom integration with its actions.

    .PARAMETER CustomIntegrationId
        Defines the custom_integration_id value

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
        Get-SentinelOneHyperAutomateCustomIntegrationImportExportExportById -CustomIntegrationId '1234567890'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export/{custom_integration_id} endpoint

    .EXAMPLE
        Get-SentinelOneHyperAutomateCustomIntegrationImportExportExportById -CustomIntegrationId '1234567890' -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export/{custom_integration_id} endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export/{custom_integration_id}
        Required permissions : Hyper Automate.customIntegrationsEdit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateCustomIntegrationImportExportExportById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1HyperAutomateCustomIntegrationImportExportExportById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'custom_integration_id')]
        [ValidateNotNullOrEmpty()]
        [string]$CustomIntegrationId,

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

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/custom-integration-import-export/export/$([System.Uri]::EscapeDataString($CustomIntegrationId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'CustomIntegrationId', 'Cicdschema'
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

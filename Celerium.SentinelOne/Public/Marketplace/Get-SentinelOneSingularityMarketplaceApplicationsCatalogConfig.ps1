function Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig {
<#
    .SYNOPSIS
        Get Configuration Fields

    .DESCRIPTION
        The Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig cmdlet invokes the GET method of the /web/api/v2.1/singularity-marketplace/applications-catalog/{applicationCatalogId}/config endpoint (Get Configuration Fields)

        Get the Configuration Fields of the Catalog Application.

    .PARAMETER ApplicationCatalogId
        Defines the applicationCatalogId value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig -ApplicationCatalogId '1234567890'

        Returns the result of the /web/api/v2.1/singularity-marketplace/applications-catalog/{applicationCatalogId}/config endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/singularity-marketplace/applications-catalog/{applicationCatalogId}/config
        Required permissions : Singularity Marketplace.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsCatalogConfig.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SingularityMarketplaceApplicationsCatalogConfig')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$ApplicationCatalogId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/singularity-marketplace/applications-catalog/$([System.Uri]::EscapeDataString($ApplicationCatalogId))/config"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ApplicationCatalogId'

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

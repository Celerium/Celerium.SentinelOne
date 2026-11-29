function Get-SentinelOneSingularityMarketplaceApplicationsConfig {
<#
    .SYNOPSIS
        Get Configuration Fields For Installed Application

    .DESCRIPTION
        The Get-SentinelOneSingularityMarketplaceApplicationsConfig cmdlet invokes the GET method of the /web/api/v2.1/singularity-marketplace/applications/{applicationId}/config endpoint (Get Configuration Fields For Installed Application)

        Get the Catalog Application Configuration Fields.

    .PARAMETER ApplicationId
        Defines the applicationId value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSingularityMarketplaceApplicationsConfig -ApplicationId '1234567890'

        Returns the result of the /web/api/v2.1/singularity-marketplace/applications/{applicationId}/config endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/singularity-marketplace/applications/{applicationId}/config
        Required permissions : Singularity Marketplace.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsConfig.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SingularityMarketplaceApplicationsConfig')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$ApplicationId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/singularity-marketplace/applications/$([System.Uri]::EscapeDataString($ApplicationId))/config"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ApplicationId'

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

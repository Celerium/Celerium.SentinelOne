function Get-SentinelOneXdrAssetsDataAnalysisFiltersFreeText {
<#
    .SYNOPSIS
        Free text filters

    .DESCRIPTION
        The Get-SentinelOneXdrAssetsDataAnalysisFiltersFreeText cmdlet invokes the GET method of the /web/api/v2.1/xdr/assets/data-analysis/filters/free-text endpoint (Free text filters)

        Get free text filters

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneXdrAssetsDataAnalysisFiltersFreeText

        Returns the result of the /web/api/v2.1/xdr/assets/data-analysis/filters/free-text endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/xdr/assets/data-analysis/filters/free-text
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Get-SentinelOneXdrAssetsDataAnalysisFiltersFreeText.html
#>

    [CmdletBinding()]
    [Alias('Get-S1XdrAssetsDataAnalysisFiltersFreeText')]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/xdr/assets/data-analysis/filters/free-text"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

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

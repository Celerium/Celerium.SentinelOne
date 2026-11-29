function Get-SentinelOneSingularityMarketplaceApplicationsLog {
<#
    .SYNOPSIS
        Get application log

    .DESCRIPTION
        The Get-SentinelOneSingularityMarketplaceApplicationsLog cmdlet invokes the GET method of the /web/api/v2.1/singularity-marketplace/applications/{id}/log endpoint (Get application log)

        Returns application invocation log.

    .PARAMETER Id
        Application ID

    .PARAMETER OnlyErrors
        If true, only logs with error status ('Failure' or 'Retry') will be returned

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSingularityMarketplaceApplicationsLog -Id '1234567890'

        Returns the result of the /web/api/v2.1/singularity-marketplace/applications/{id}/log endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/singularity-marketplace/applications/{id}/log
        Required permissions : Singularity Marketplace.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Get-SentinelOneSingularityMarketplaceApplicationsLog.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SingularityMarketplaceApplicationsLog')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [Alias('only_errors')]
        [string]$OnlyErrors,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/singularity-marketplace/applications/$([System.Uri]::EscapeDataString($Id))/log"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id' -NameMap @{ 'OnlyErrors' = 'only_errors' }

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

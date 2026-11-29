function Get-SentinelOneDetectionLibraryRulesFreeTextFilters {
<#
    .SYNOPSIS
        Free-Text Filters

    .DESCRIPTION
        The Get-SentinelOneDetectionLibraryRulesFreeTextFilters cmdlet invokes the GET method of the /web/api/v2.1/detection-library/rules/free-text-filters endpoint (Free-Text Filters)

        Get a metadata list of the available free-text filters

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDetectionLibraryRulesFreeTextFilters

        Returns the result of the /web/api/v2.1/detection-library/rules/free-text-filters endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/detection-library/rules/free-text-filters
        Required permissions : Custom Rules.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibraryRulesFreeTextFilters.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DetectionLibraryRulesFreeTextFilters')]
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

        $ResourceUri = "/web/api/v2.1/detection-library/rules/free-text-filters"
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

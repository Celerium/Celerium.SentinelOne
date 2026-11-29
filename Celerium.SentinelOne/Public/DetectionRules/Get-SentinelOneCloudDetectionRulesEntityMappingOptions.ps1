function Get-SentinelOneCloudDetectionRulesEntityMappingOptions {
<#
    .SYNOPSIS
        Get Entity Mapping Options

    .DESCRIPTION
        The Get-SentinelOneCloudDetectionRulesEntityMappingOptions cmdlet invokes the GET method of the /web/api/v2.1/cloud-detection/rules/entity-mapping-options endpoint (Get Entity Mapping Options)

        Get available entity mapping options. Returns valid asset surfaces, their properties, and limits.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCloudDetectionRulesEntityMappingOptions

        Returns the result of the /web/api/v2.1/cloud-detection/rules/entity-mapping-options endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/cloud-detection/rules/entity-mapping-options
        Required permissions : Custom Rules.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneCloudDetectionRulesEntityMappingOptions.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CloudDetectionRulesEntityMappingOptions')]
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

        $ResourceUri = "/web/api/v2.1/cloud-detection/rules/entity-mapping-options"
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

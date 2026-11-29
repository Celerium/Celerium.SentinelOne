function Get-SentinelOneDetectionLibrarySurfaces {
<#
    .SYNOPSIS
        Get Surfaces

    .DESCRIPTION
        The Get-SentinelOneDetectionLibrarySurfaces cmdlet invokes the GET method of the /web/api/v2.1/detection-library/surfaces endpoint (Get Surfaces)

        Get all Surfaces valid for Managed Detection Rules

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDetectionLibrarySurfaces

        Returns the result of the /web/api/v2.1/detection-library/surfaces endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/detection-library/surfaces
        Required permissions : Custom Rules.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Get-SentinelOneDetectionLibrarySurfaces.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DetectionLibrarySurfaces')]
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

        $ResourceUri = "/web/api/v2.1/detection-library/surfaces"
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

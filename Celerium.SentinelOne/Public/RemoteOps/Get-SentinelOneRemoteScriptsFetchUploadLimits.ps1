function Get-SentinelOneRemoteScriptsFetchUploadLimits {
<#
    .SYNOPSIS
        Get upload limit for Package

    .DESCRIPTION
        The Get-SentinelOneRemoteScriptsFetchUploadLimits cmdlet invokes the GET method of the /web/api/v2.1/remote-scripts/fetch-upload-limits endpoint (Get upload limit for Package)

        Get upload limit for Package

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteScriptsFetchUploadLimits

        Returns the result of the /web/api/v2.1/remote-scripts/fetch-upload-limits endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-scripts/fetch-upload-limits
        Required permissions : Remote Script Orchestration.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteScriptsFetchUploadLimits.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteScriptsFetchUploadLimits')]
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

        $ResourceUri = "/web/api/v2.1/remote-scripts/fetch-upload-limits"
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

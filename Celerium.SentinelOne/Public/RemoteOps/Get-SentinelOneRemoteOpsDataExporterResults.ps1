function Get-SentinelOneRemoteOpsDataExporterResults {
<#
    .SYNOPSIS
        Get results sent to data exporter

    .DESCRIPTION
        The Get-SentinelOneRemoteOpsDataExporterResults cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/data-exporter/results endpoint (Get results sent to data exporter)

        Get results sent to data exporter

    .PARAMETER AgentId
        Id of the agent the data came from

    .PARAMETER TaskId
        Task id

    .PARAMETER MaliciousGroupId
        Threat malicious group id

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteOpsDataExporterResults -AgentId '1234567890'

        Returns the result of the /web/api/v2.1/remote-ops/data-exporter/results endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-ops/data-exporter/results
        Required permissions : N/A
        Optional permissions : Remote Script Orchestration.view, Remote Ops Forensics.view, Remote Script Orchestration.viewDestinationResults

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsDataExporterResults.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteOpsDataExporterResults')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$AgentId,

        [Parameter(Mandatory = $false)]
        [string]$TaskId,

        [Parameter(Mandatory = $false)]
        [string]$MaliciousGroupId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/remote-ops/data-exporter/results"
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

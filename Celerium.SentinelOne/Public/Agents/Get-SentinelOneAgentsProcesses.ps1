function Get-SentinelOneAgentsProcesses {
<#
    .SYNOPSIS
        Processes

    .DESCRIPTION
        The Get-SentinelOneAgentsProcesses cmdlet invokes the GET method of the /web/api/v2.1/agents/processes endpoint (Processes)

        [OBSOLETE] Returns empty array. To get processes of an Agent, see Applications.

    .PARAMETER Ids
        Agent ID list. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAgentsProcesses -Ids '1234567890'

        Returns the result of the /web/api/v2.1/agents/processes endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/agents/processes
        Required permissions : Endpoints.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentsProcesses.html
#>

    [CmdletBinding()]
    [Alias('Get-S1AgentsProcesses')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/agents/processes"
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

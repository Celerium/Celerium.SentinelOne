function Get-SentinelOneAgentsApplications {
<#
    .SYNOPSIS
        Applications

    .DESCRIPTION
        The Get-SentinelOneAgentsApplications cmdlet invokes the GET method of the /web/api/v2.1/agents/applications endpoint (Applications)

        Get the installed applications for a specific Agent.
        To get the Agent ID, run "agents".

    .PARAMETER Ids
        Agent ID list. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneAgentsApplications -Ids '1234567890'

        Returns the result of the /web/api/v2.1/agents/applications endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/agents/applications
        Required permissions : Endpoints.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Agents/Get-SentinelOneAgentsApplications.html
#>

    [CmdletBinding()]
    [Alias('Get-S1AgentsApplications')]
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

        $ResourceUri = "/web/api/v2.1/agents/applications"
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

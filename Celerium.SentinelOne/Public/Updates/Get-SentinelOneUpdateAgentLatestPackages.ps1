function Get-SentinelOneUpdateAgentLatestPackages {
<#
    .SYNOPSIS
        Latest Packages by OS

    .DESCRIPTION
        The Get-SentinelOneUpdateAgentLatestPackages cmdlet invokes the GET method of the /web/api/v2.1/update/agent/latest-packages endpoint (Latest Packages by OS)

        [DEPRECATED] Use "Latest packages" API call instead ("GET /web/api/v2.1/update/agent/packages").

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER PackageType
        Package type. Example: "Agent".

        Allowed values:
        'Agent', 'Ranger', 'AgentAndRanger'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUpdateAgentLatestPackages

        Returns the result of the /web/api/v2.1/update/agent/latest-packages endpoint

    .EXAMPLE
        Get-SentinelOneUpdateAgentLatestPackages -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/update/agent/latest-packages endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/update/agent/latest-packages
        Required permissions : Packages.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Updates/Get-SentinelOneUpdateAgentLatestPackages.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UpdateAgentLatestPackages')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Agent', 'Ranger', 'AgentAndRanger')]
        [string]$PackageType,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/update/agent/latest-packages"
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

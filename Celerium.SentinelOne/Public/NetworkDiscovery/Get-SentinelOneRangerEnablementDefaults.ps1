function Get-SentinelOneRangerEnablementDefaults {
<#
    .SYNOPSIS
        Features Configuration for New Sites

    .DESCRIPTION
        The Get-SentinelOneRangerEnablementDefaults cmdlet invokes the GET method of the /web/api/v2.1/ranger/enablement/defaults endpoint (Features Configuration for New Sites)

        [DEPRECATED] Use the Update Account, Get Account, Get Sites, or the Update Site Add-ons APIs instead..

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRangerEnablementDefaults

        Returns the result of the /web/api/v2.1/ranger/enablement/defaults endpoint

    .EXAMPLE
        Get-SentinelOneRangerEnablementDefaults -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/ranger/enablement/defaults endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/ranger/enablement/defaults
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerEnablementDefaults.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RangerEnablementDefaults')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/ranger/enablement/defaults"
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

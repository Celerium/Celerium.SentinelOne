function Get-SentinelOneNacConfigNacSettings {
<#
    .SYNOPSIS
        Get NAC settings

    .DESCRIPTION
        The Get-SentinelOneNacConfigNacSettings cmdlet invokes the GET method of the /web/api/v2.1/nac/config/api/v1/nac/settings endpoint (Get NAC settings)

        Retrieves NAC Application Control settings for the given scope or default settings

    .PARAMETER ScopeType
        Scope type (ACCOUNT, SITE, GROUP)

    .PARAMETER ScopeId
        Scope ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneNacConfigNacSettings

        Returns the result of the /web/api/v2.1/nac/config/api/v1/nac/settings endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/nac/config/api/v1/nac/settings
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Get-SentinelOneNacConfigNacSettings.html
#>

    [CmdletBinding()]
    [Alias('Get-S1NacConfigNacSettings')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$ScopeType,

        [Parameter(Mandatory = $false)]
        [string]$ScopeId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/settings"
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

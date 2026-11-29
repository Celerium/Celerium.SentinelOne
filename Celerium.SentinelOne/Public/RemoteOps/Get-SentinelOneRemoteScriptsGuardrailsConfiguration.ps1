function Get-SentinelOneRemoteScriptsGuardrailsConfiguration {
<#
    .SYNOPSIS
        Gets a guardrails configuration for a given scope

    .DESCRIPTION
        The Get-SentinelOneRemoteScriptsGuardrailsConfiguration cmdlet invokes the GET method of the /web/api/v2.1/remote-scripts/guardrails/configuration endpoint (Gets a guardrails configuration for a given scope)

        Gets a guardrails configuration for a given scope

    .PARAMETER ScopeId
        Scope ID. Example: "225494730938493804".

    .PARAMETER ScopeLevel
        Scope level. Example: "account".

        Allowed values:
        'account', 'site', 'group'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteScriptsGuardrailsConfiguration -ScopeId '1234567890' -ScopeLevel 'account'

        Returns the result of the /web/api/v2.1/remote-scripts/guardrails/configuration endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-scripts/guardrails/configuration
        Required permissions : Remote Script Orchestration.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteScriptsGuardrailsConfiguration.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteScriptsGuardrailsConfiguration')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeId,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('account', 'site', 'group')]
        [string]$ScopeLevel,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/remote-scripts/guardrails/configuration"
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

function Set-SentinelOneRemoteScriptsGuardrailsConfiguration {
<#
    .SYNOPSIS
        Updates or inserts (if record does not exist) a guardrails configuration

    .DESCRIPTION
        The Set-SentinelOneRemoteScriptsGuardrailsConfiguration cmdlet invokes the POST method of the /web/api/v2.1/remote-scripts/guardrails/configuration endpoint (Updates or inserts (if record does not exist) a guardrails configuration)

        Updates or inserts (if record does not exist) a guardrails configuration

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: enabled, endpointsQuantity, scopeId, scopeLevel, scriptTypes

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRemoteScriptsGuardrailsConfiguration -WhatIf

        Shows the POST request to the /web/api/v2.1/remote-scripts/guardrails/configuration endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/remote-scripts/guardrails/configuration
        Required permissions : Remote Script Orchestration.manageGuardrails

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Set-SentinelOneRemoteScriptsGuardrailsConfiguration.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RemoteScriptsGuardrailsConfiguration')]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/remote-scripts/guardrails/configuration"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

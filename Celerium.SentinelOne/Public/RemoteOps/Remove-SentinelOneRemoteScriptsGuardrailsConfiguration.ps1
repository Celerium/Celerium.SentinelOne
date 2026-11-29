function Remove-SentinelOneRemoteScriptsGuardrailsConfiguration {
<#
    .SYNOPSIS
        Deletes a specific guardrails configuration

    .DESCRIPTION
        The Remove-SentinelOneRemoteScriptsGuardrailsConfiguration cmdlet invokes the DELETE method of the /web/api/v2.1/remote-scripts/guardrails/configuration endpoint (Deletes a specific guardrails configuration)

        Deletes a specific guardrails configuration

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: scopeId, scopeLevel

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneRemoteScriptsGuardrailsConfiguration -WhatIf

        Shows the DELETE request to the /web/api/v2.1/remote-scripts/guardrails/configuration endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/remote-scripts/guardrails/configuration
        Required permissions : Remote Script Orchestration.manageGuardrails

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Remove-SentinelOneRemoteScriptsGuardrailsConfiguration.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1RemoteScriptsGuardrailsConfiguration')]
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
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

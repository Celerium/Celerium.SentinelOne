function Get-SentinelOneRemoteScriptsScriptContent {
<#
    .SYNOPSIS
        Get script content

    .DESCRIPTION
        The Get-SentinelOneRemoteScriptsScriptContent cmdlet invokes the GET method of the /web/api/v2.1/remote-scripts/script-content endpoint (Get script content)

        Get Script content by script id

    .PARAMETER ScriptId
        Script ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteScriptsScriptContent

        Returns the result of the /web/api/v2.1/remote-scripts/script-content endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-scripts/script-content
        Required permissions : Remote Script Orchestration.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteScriptsScriptContent.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteScriptsScriptContent')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$ScriptId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/remote-scripts/script-content"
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

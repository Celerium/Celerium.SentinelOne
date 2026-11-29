function Set-SentinelOneRemoteScripts {
<#
    .SYNOPSIS
        Upload New Script

    .DESCRIPTION
        The Set-SentinelOneRemoteScripts cmdlet invokes the POST method of the /web/api/v2.1/remote-scripts endpoint (Upload New Script)

        Upload a new script file. The file and various properties are required. To see the mandatory and optional parameters and their valid values, see the Body Schema or click Run On Console.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRemoteScripts -WhatIf

        Shows the POST request to the /web/api/v2.1/remote-scripts endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/remote-scripts
        The multipart/form-data body of this endpoint is not supported by this function
        Required permissions : Remote Script Orchestration.upload

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Set-SentinelOneRemoteScripts.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RemoteScripts')]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/remote-scripts"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

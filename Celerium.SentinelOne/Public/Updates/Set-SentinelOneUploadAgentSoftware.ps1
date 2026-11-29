function Set-SentinelOneUploadAgentSoftware {
<#
    .SYNOPSIS
        Upload Agent Package

    .DESCRIPTION
        The Set-SentinelOneUploadAgentSoftware cmdlet invokes the POST method of the /web/api/v2.1/upload/agent/software endpoint (Upload Agent Package)

        If you have an On-Prem Management or you are a participant in the Beta program, you can use this command to upload an Agent package to the Management. Then you can deploy the Agent to update endpoints.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUploadAgentSoftware -WhatIf

        Shows the POST request to the /web/api/v2.1/upload/agent/software endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/upload/agent/software
        The multipart/form-data body of this endpoint is not supported by this function
        Required permissions : Packages.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Updates/Set-SentinelOneUploadAgentSoftware.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UploadAgentSoftware')]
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

        $ResourceUri = "/web/api/v2.1/upload/agent/software"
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

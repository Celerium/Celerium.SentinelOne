function Get-SentinelOneNacConfigNacLabels {
<#
    .SYNOPSIS
        Get all NAC labels

    .DESCRIPTION
        The Get-SentinelOneNacConfigNacLabels cmdlet invokes the GET method of the /web/api/v2.1/nac/config/api/v1/nac/labels endpoint (Get all NAC labels)

        Retrieves all available labels for NAC rules

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneNacConfigNacLabels

        Returns the result of the /web/api/v2.1/nac/config/api/v1/nac/labels endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/nac/config/api/v1/nac/labels
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Get-SentinelOneNacConfigNacLabels.html
#>

    [CmdletBinding()]
    [Alias('Get-S1NacConfigNacLabels')]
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

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/labels"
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

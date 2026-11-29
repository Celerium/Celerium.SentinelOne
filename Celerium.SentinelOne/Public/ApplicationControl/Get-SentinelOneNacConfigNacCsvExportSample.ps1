function Get-SentinelOneNacConfigNacCsvExportSample {
<#
    .SYNOPSIS
        Download sample CSV file

    .DESCRIPTION
        The Get-SentinelOneNacConfigNacCsvExportSample cmdlet invokes the GET method of the /web/api/v2.1/nac/config/api/v1/nac/csv/export/sample endpoint (Download sample CSV file)

        Returns a presigned URL to download a sample NAC rules CSV file for reference

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneNacConfigNacCsvExportSample

        Returns the result of the /web/api/v2.1/nac/config/api/v1/nac/csv/export/sample endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/nac/config/api/v1/nac/csv/export/sample
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Get-SentinelOneNacConfigNacCsvExportSample.html
#>

    [CmdletBinding()]
    [Alias('Get-S1NacConfigNacCsvExportSample')]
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

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/csv/export/sample"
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

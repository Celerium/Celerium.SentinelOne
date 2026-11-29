function Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId {
<#
    .SYNOPSIS
        Get CSV export status

    .DESCRIPTION
        The Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId cmdlet invokes the GET method of the /web/api/v2.1/nac/config/api/v1/nac/csv/export/status/{fileOperationId} endpoint (Get CSV export status)

        Retrieves the current status of a CSV export request

    .PARAMETER FileOperationId
        Defines the fileOperationId value

    .PARAMETER ScopeType
        Scope Type

    .PARAMETER ScopeId
        Scope ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId -FileOperationId '1234567890'

        Returns the result of the /web/api/v2.1/nac/config/api/v1/nac/csv/export/status/{fileOperationId} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/nac/config/api/v1/nac/csv/export/status/{fileOperationId}
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Get-SentinelOneNacConfigNacCsvExportStatusByFileOperationId.html
#>

    [CmdletBinding()]
    [Alias('Get-S1NacConfigNacCsvExportStatusByFileOperationId')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id')]
        [ValidateNotNullOrEmpty()]
        [string]$FileOperationId,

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

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/csv/export/status/$([System.Uri]::EscapeDataString($FileOperationId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'FileOperationId'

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

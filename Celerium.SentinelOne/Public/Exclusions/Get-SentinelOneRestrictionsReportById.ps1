function Get-SentinelOneRestrictionsReportById {
<#
    .SYNOPSIS
        Get Blocklist Import Validation Report

    .DESCRIPTION
        The Get-SentinelOneRestrictionsReportById cmdlet invokes the GET method of the /web/api/v2.1/restrictions/report/{report_id} endpoint (Get Blocklist Import Validation Report)

        Get the Validation Report generated for the import to help you fix entries that did not import successfully

    .PARAMETER ReportId
        The ID of the requested Validation Report. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRestrictionsReportById -ReportId '1234567890'

        Returns the result of the /web/api/v2.1/restrictions/report/{report_id} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/restrictions/report/{report_id}
        Required permissions : Exclusions.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Get-SentinelOneRestrictionsReportById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RestrictionsReportById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'report_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ReportId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/restrictions/report/$([System.Uri]::EscapeDataString($ReportId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ReportId'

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

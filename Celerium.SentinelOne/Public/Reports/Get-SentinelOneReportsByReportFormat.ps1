function Get-SentinelOneReportsByReportFormat {
<#
    .SYNOPSIS
        Download Default Report

    .DESCRIPTION
        The Get-SentinelOneReportsByReportFormat cmdlet invokes the GET method of the /web/api/v2.1/reports/{report_id}/{report_format} endpoint (Download Default Report)

        When the Management generates a default report, it is uploaded to the Management Console. Default Reports require Reports permission and appropriate license. Use this command to get the report as a PDF or HTML file. To get the ID of the report, see Get Default Reports.

    .PARAMETER ReportId
        Report ID. Example: "225494730938493804".

    .PARAMETER ReportFormat
        Report format. Example: "pdf".

        Allowed values:
        'pdf', 'html'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneReportsByReportFormat -ReportId '1234567890' -ReportFormat 'pdf'

        Returns the result of the /web/api/v2.1/reports/{report_id}/{report_format} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/reports/{report_id}/{report_format}
        Required permissions : Reports Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Reports/Get-SentinelOneReportsByReportFormat.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ReportsByReportFormat')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('report_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ReportId,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [Alias('report_format')]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('pdf', 'html')]
        [string]$ReportFormat,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/reports/$([System.Uri]::EscapeDataString($ReportId))/$([System.Uri]::EscapeDataString($ReportFormat))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ReportId', 'ReportFormat'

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

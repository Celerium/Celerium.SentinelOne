function Get-SentinelOneThreatsMitigationReportById {
<#
    .SYNOPSIS
        Export Mitigation Report

    .DESCRIPTION
        The Get-SentinelOneThreatsMitigationReportById cmdlet invokes the GET method of the /web/api/v2.1/threats/mitigation-report/{report_id} endpoint (Export Mitigation Report)

        Export the mitigation report as a CSV file.

    .PARAMETER ReportId
        Mitigation report ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneThreatsMitigationReportById -ReportId '1234567890'

        Returns the result of the /web/api/v2.1/threats/mitigation-report/{report_id} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/threats/mitigation-report/{report_id}
        Required permissions : Activity Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreatsMitigationReportById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ThreatsMitigationReportById')]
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

        $ResourceUri = "/web/api/v2.1/threats/mitigation-report/$([System.Uri]::EscapeDataString($ReportId))"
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

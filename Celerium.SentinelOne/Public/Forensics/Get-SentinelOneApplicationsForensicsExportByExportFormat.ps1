function Get-SentinelOneApplicationsForensicsExportByExportFormat {
<#
    .SYNOPSIS
        Export Application

    .DESCRIPTION
        The Get-SentinelOneApplicationsForensicsExportByExportFormat cmdlet invokes the GET method of the /web/api/v2.1/applications/{application_id}/forensics/export/{export_format} endpoint (Export Application)

        [DEPRECATED] Returns an empty array

    .PARAMETER ApplicationId
        Application ID. Example: "56ee72a79c7e5c62dd36e6b1".

    .PARAMETER ExportFormat
        Export format. Example: "csv".

        Allowed values:
        'csv', 'json'

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationsForensicsExportByExportFormat -ApplicationId '1234567890' -ExportFormat 'csv'

        Returns the result of the /web/api/v2.1/applications/{application_id}/forensics/export/{export_format} endpoint

    .EXAMPLE
        Get-SentinelOneApplicationsForensicsExportByExportFormat -ApplicationId '1234567890' -ExportFormat 'csv' -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/applications/{application_id}/forensics/export/{export_format} endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/applications/{application_id}/forensics/export/{export_format}
        Required permissions : Threats.view, Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Forensics/Get-SentinelOneApplicationsForensicsExportByExportFormat.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationsForensicsExportByExportFormat')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('application_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ApplicationId,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [Alias('export_format')]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('csv', 'json')]
        [string]$ExportFormat,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/applications/$([System.Uri]::EscapeDataString($ApplicationId))/forensics/export/$([System.Uri]::EscapeDataString($ExportFormat))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ApplicationId', 'ExportFormat'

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

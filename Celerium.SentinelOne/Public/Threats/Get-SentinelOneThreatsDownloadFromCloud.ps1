function Get-SentinelOneThreatsDownloadFromCloud {
<#
    .SYNOPSIS
        Download from cloud

    .DESCRIPTION
        The Get-SentinelOneThreatsDownloadFromCloud cmdlet invokes the GET method of the /web/api/v2.1/threats/{threat_id}/download-from-cloud endpoint (Download from cloud)

        Download threat file from cloud.

    .PARAMETER ThreatId
        Threat ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneThreatsDownloadFromCloud -ThreatId '1234567890'

        Returns the result of the /web/api/v2.1/threats/{threat_id}/download-from-cloud endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/threats/{threat_id}/download-from-cloud
        Required permissions : Threats.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreatsDownloadFromCloud.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ThreatsDownloadFromCloud')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'threat_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ThreatId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/threats/$([System.Uri]::EscapeDataString($ThreatId))/download-from-cloud"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ThreatId'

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

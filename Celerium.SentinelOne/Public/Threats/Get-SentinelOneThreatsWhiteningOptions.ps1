function Get-SentinelOneThreatsWhiteningOptions {
<#
    .SYNOPSIS
        Exclusion Options

    .DESCRIPTION
        The Get-SentinelOneThreatsWhiteningOptions cmdlet invokes the GET method of the /web/api/v2.1/threats/{threat_id}/whitening-options endpoint (Exclusion Options)

        Get the Exclusion types that can be created from the detection data.
        For example, if a threat is a file with a detected SHA1 hash and pathname, the values of the whiteningOptions in the response are "path" and "file_hash". This command requires the ID of the threat, which you can get from "threats" (see Get Threats). To create an Exclusion, see Exclusions.

    .PARAMETER ThreatId
        Threat ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneThreatsWhiteningOptions -ThreatId '1234567890'

        Returns the result of the /web/api/v2.1/threats/{threat_id}/whitening-options endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/threats/{threat_id}/whitening-options
        Required permissions : Threats.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Threats/Get-SentinelOneThreatsWhiteningOptions.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ThreatsWhiteningOptions')]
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

        $ResourceUri = "/web/api/v2.1/threats/$([System.Uri]::EscapeDataString($ThreatId))/whitening-options"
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

function Get-SentinelOneApplicationsForensics {
<#
    .SYNOPSIS
        Application Forensics

    .DESCRIPTION
        The Get-SentinelOneApplicationsForensics cmdlet invokes the GET method of the /web/api/v2.1/applications/{application_id}/forensics endpoint (Application Forensics)

        DEPRECATED

    .PARAMETER ApplicationId
        Application ID. Example: "56ee72a79c7e5c62dd36e6b1".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationsForensics -ApplicationId '1234567890'

        Returns the result of the /web/api/v2.1/applications/{application_id}/forensics endpoint

    .EXAMPLE
        Get-SentinelOneApplicationsForensics -ApplicationId '1234567890' -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/applications/{application_id}/forensics endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/applications/{application_id}/forensics
        Required permissions : Threats.view, Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Forensics/Get-SentinelOneApplicationsForensics.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationsForensics')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'application_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ApplicationId,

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

        $ResourceUri = "/web/api/v2.1/applications/$([System.Uri]::EscapeDataString($ApplicationId))/forensics"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ApplicationId'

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

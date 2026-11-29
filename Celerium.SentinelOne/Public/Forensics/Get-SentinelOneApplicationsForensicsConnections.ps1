function Get-SentinelOneApplicationsForensicsConnections {
<#
    .SYNOPSIS
        Application Connections

    .DESCRIPTION
        The Get-SentinelOneApplicationsForensicsConnections cmdlet invokes the GET method of the /web/api/v2.1/applications/{application_id}/forensics/connections endpoint (Application Connections)

        [DEPRECATED] Returns an empty array

    .PARAMETER ApplicationId
        Application ID. Example: "56ee72a79c7e5c62dd36e6b1".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER CountryCode
        Country code

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationsForensicsConnections -ApplicationId '1234567890'

        Returns the result of the /web/api/v2.1/applications/{application_id}/forensics/connections endpoint

    .EXAMPLE
        Get-SentinelOneApplicationsForensicsConnections -ApplicationId '1234567890' -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/applications/{application_id}/forensics/connections endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/applications/{application_id}/forensics/connections
        Required permissions : Threats.view, Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Forensics/Get-SentinelOneApplicationsForensicsConnections.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationsForensicsConnections')]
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
        [Alias('country_code')]
        [string]$CountryCode,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/applications/$([System.Uri]::EscapeDataString($ApplicationId))/forensics/connections"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ApplicationId' -NameMap @{ 'CountryCode' = 'country_code' }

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

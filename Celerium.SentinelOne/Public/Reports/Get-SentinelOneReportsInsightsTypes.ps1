function Get-SentinelOneReportsInsightsTypes {
<#
    .SYNOPSIS
        Get Default Insight Reports

    .DESCRIPTION
        The Get-SentinelOneReportsInsightsTypes cmdlet invokes the GET method of the /web/api/v2.1/reports/insights/types endpoint (Get Default Insight Reports)

        Get the Insight Report types for Default Reports. Default Reports require Reports permission and appropriate license. These reports show high-level and detailed information on the state of your endpoint security. Reports include statistics, trends, and summaries with easy to read and actionable information about your network. Use this command to see the predefined reports. This command does not give data for specific reports.

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER ForceUpdate
        Force update

        Default value: False

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneReportsInsightsTypes

        Returns the result of the /web/api/v2.1/reports/insights/types endpoint

    .EXAMPLE
        Get-SentinelOneReportsInsightsTypes -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/reports/insights/types endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/reports/insights/types
        Required permissions : Reports Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Reports/Get-SentinelOneReportsInsightsTypes.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ReportsInsightsTypes')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$ForceUpdate,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/reports/insights/types"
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

function Set-SentinelOneReportsDeleteReports {
<#
    .SYNOPSIS
        Delete Default Reports

    .DESCRIPTION
        The Set-SentinelOneReportsDeleteReports cmdlet invokes the POST method of the /web/api/v2.1/reports/delete-reports endpoint (Delete Default Reports)

        Delete the default reports that match the filter. Default Reports require Reports permission and appropriate license. To delete a specific report, use its ID (see Get Default Reports).

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
        - filter (object) - Filter
            Properties: accountIds, createdAt__gte, createdAt__lte, frequency, fromDate, groupIds, id, ids, interval, name, query, scheduleType, scope, siteIds, toDate

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneReportsDeleteReports -WhatIf

        Shows the POST request to the /web/api/v2.1/reports/delete-reports endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/reports/delete-reports
        Required permissions : Reports Page.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Reports/Set-SentinelOneReportsDeleteReports.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ReportsDeleteReports')]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/reports/delete-reports"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

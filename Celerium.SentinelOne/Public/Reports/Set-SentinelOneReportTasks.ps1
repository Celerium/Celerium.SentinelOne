function Set-SentinelOneReportTasks {
<#
    .SYNOPSIS
        Create Default Report Task

    .DESCRIPTION
        The Set-SentinelOneReportTasks cmdlet invokes the POST method of the /web/api/v2.1/report-tasks endpoint (Create Default Report Task)

        Create a task to generate a default report immediately, one time in the future, or on a schedule. Default Reports require Reports permission and appropriate license. Best Practice: Get Default Report Tasks first, to have a basis for a new task.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: attachmentTypes, day, frequency, fromDate, insightTypes, isTrend, name, recipients, scheduleType, toDate
        - filter (object) - Filter
            Properties: accountIds, scope, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneReportTasks -WhatIf

        Shows the POST request to the /web/api/v2.1/report-tasks endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/report-tasks
        Required permissions : Reports Page.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Reports/Set-SentinelOneReportTasks.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ReportTasks')]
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

        $ResourceUri = "/web/api/v2.1/report-tasks"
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

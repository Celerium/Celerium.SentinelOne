function Set-SentinelOneReportsDeleteTasks {
<#
    .SYNOPSIS
        Delete Default Report Tasks

    .DESCRIPTION
        The Set-SentinelOneReportsDeleteTasks cmdlet invokes the POST method of the /web/api/v2.1/reports/delete-tasks endpoint (Delete Default Report Tasks)

        You can schedule a default report to be generated on a routine. Default Reports require Reports permission and appropriate license. Use this command to remove a task to generate a report in the future. To get an ID to delete a specific task, see Get Default Report Tasks.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
        - filter (object) - Filter
            Properties: accountIds, createdAt__gte, createdAt__lte, frequency, groupIds, id, ids, interval, isTrend, name, query, scheduleType, scope, siteIds, sites

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneReportsDeleteTasks -WhatIf

        Shows the POST request to the /web/api/v2.1/reports/delete-tasks endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/reports/delete-tasks
        Required permissions : Reports Page.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Reports/Set-SentinelOneReportsDeleteTasks.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ReportsDeleteTasks')]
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

        $ResourceUri = "/web/api/v2.1/reports/delete-tasks"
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

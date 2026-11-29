function Set-SentinelOneReportTasksById {
<#
    .SYNOPSIS
        Update Default Report Task

    .DESCRIPTION
        The Set-SentinelOneReportTasksById cmdlet invokes the PUT method of the /web/api/v2.1/report-tasks/{task_id} endpoint (Update Default Report Task)

        Update the default report task of the given ID. Default Reports require Reports permission and appropriate license. To get the task ID, and the data to change, run Get Default Report Tasks.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER TaskId
        Task ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: attachmentTypes, id, name, recipients

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneReportTasksById -TaskId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/report-tasks/{task_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/report-tasks/{task_id}
        Required permissions : Reports Page.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Reports/Set-SentinelOneReportTasksById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ReportTasksById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'task_id')]
        [ValidateNotNullOrEmpty()]
        [string]$TaskId,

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

        $ResourceUri = "/web/api/v2.1/report-tasks/$([System.Uri]::EscapeDataString($TaskId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'TaskId', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

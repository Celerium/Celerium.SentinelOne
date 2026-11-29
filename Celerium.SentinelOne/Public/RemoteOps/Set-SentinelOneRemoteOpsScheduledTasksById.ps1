function Set-SentinelOneRemoteOpsScheduledTasksById {
<#
    .SYNOPSIS
        Update existing Scheduled task

    .DESCRIPTION
        The Set-SentinelOneRemoteOpsScheduledTasksById cmdlet invokes the PUT method of the /web/api/v2.1/remote-ops/scheduled-tasks/{scheduled_task_id} endpoint (Update existing Scheduled task)

        Update existing Scheduled task

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ScheduledTaskId
        Scheduled Task ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: scheduling

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRemoteOpsScheduledTasksById -ScheduledTaskId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/remote-ops/scheduled-tasks/{scheduled_task_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/remote-ops/scheduled-tasks/{scheduled_task_id}
        Required permissions : Remote Script Orchestration.updateScheduledTasks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Set-SentinelOneRemoteOpsScheduledTasksById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RemoteOpsScheduledTasksById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'scheduled_task_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ScheduledTaskId,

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

        $ResourceUri = "/web/api/v2.1/remote-ops/scheduled-tasks/$([System.Uri]::EscapeDataString($ScheduledTaskId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ScheduledTaskId', 'Data'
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

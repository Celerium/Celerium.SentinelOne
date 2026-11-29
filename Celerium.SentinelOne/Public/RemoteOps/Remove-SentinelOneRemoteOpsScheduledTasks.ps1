function Remove-SentinelOneRemoteOpsScheduledTasks {
<#
    .SYNOPSIS
        Delete multiple scheduled tasks by ID

    .DESCRIPTION
        The Remove-SentinelOneRemoteOpsScheduledTasks cmdlet invokes the DELETE method of the /web/api/v2.1/remote-ops/scheduled-tasks endpoint (Delete multiple scheduled tasks by ID)

        Delete multiple Scheduled tasks. The tasks that are not possible to delete (e.g.non-existing or user does not have proper permissions) are skipped. IDs of successfully deleted tasks are returned in response.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
        - filter (object) - Filter
            Properties: ids

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneRemoteOpsScheduledTasks -WhatIf

        Shows the DELETE request to the /web/api/v2.1/remote-ops/scheduled-tasks endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/remote-ops/scheduled-tasks
        Required permissions : Remote Script Orchestration.deleteScheduledTasks

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Remove-SentinelOneRemoteOpsScheduledTasks.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1RemoteOpsScheduledTasks')]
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

        $ResourceUri = "/web/api/v2.1/remote-ops/scheduled-tasks"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

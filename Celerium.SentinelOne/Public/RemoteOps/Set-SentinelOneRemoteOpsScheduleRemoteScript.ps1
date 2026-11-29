function Set-SentinelOneRemoteOpsScheduleRemoteScript {
<#
    .SYNOPSIS
        Schedule remote script for future run

    .DESCRIPTION
        The Set-SentinelOneRemoteOpsScheduleRemoteScript cmdlet invokes the POST method of the /web/api/v2.1/remote-ops/schedule/remote-script endpoint (Schedule remote script for future run)

        Schedule remote script for future run. The script will be scheduled for execution on all endpoints matching the filter.If appropriate, pending approval will be created for the execution.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: action, scheduling
        - filter (object) - Filter
            Properties: accountIds, groupIds, ids, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRemoteOpsScheduleRemoteScript -WhatIf

        Shows the POST request to the /web/api/v2.1/remote-ops/schedule/remote-script endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/remote-ops/schedule/remote-script
        Required permissions : Remote Script Orchestration.createScheduledTasks
        Optional permissions : Remote Script Orchestration.runActionScript, Remote Script Orchestration.runDataCollectionScript, Remote Script Orchestration.runArtifactCollectionScript

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Set-SentinelOneRemoteOpsScheduleRemoteScript.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RemoteOpsScheduleRemoteScript')]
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

        $ResourceUri = "/web/api/v2.1/remote-ops/schedule/remote-script"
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

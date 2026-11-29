function Set-SentinelOneTasksConfiguration {
<#
    .SYNOPSIS
        Create Task

    .DESCRIPTION
        The Set-SentinelOneTasksConfiguration cmdlet invokes the PUT method of the /web/api/v2.1/tasks-configuration endpoint (Create Task)

        Create a task configuration.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: inheritParentConcurrencyConfig, inheritParentMaintenanceConfig, maintenanceWindowsByDay, maxConcurrent, timezoneGmt
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, taskType, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneTasksConfiguration -WhatIf

        Shows the PUT request to the /web/api/v2.1/tasks-configuration endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/tasks-configuration
        Required permissions : Upgrade Policy.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Tasks/Set-SentinelOneTasksConfiguration.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1TasksConfiguration')]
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

        $ResourceUri = "/web/api/v2.1/tasks-configuration"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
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

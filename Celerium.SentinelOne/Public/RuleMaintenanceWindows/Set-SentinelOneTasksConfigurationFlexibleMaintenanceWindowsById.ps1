function Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById {
<#
    .SYNOPSIS
        Update Rule Maintenance Window

    .DESCRIPTION
        The Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById cmdlet invokes the PUT method of the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id} endpoint (Update Rule Maintenance Window)

        Update a rule-level maintenance window's schedule.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER WindowId
        Rule maintenance window ID. Example: "['225494730938493804']".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: active, end, frequency, interval, rules, startsOn, timezone
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, taskType, tenant
        - kind (string) - Window kind discriminator; only 'rule' can be created through this API

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById -WindowId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id}
        Required permissions : Upgrade Policy.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RuleMaintenanceWindows/Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1TasksConfigurationFlexibleMaintenanceWindowsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'window_id')]
        [ValidateNotNullOrEmpty()]
        [string]$WindowId,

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

        $ResourceUri = "/web/api/v2.1/tasks-configuration/flexible/maintenance-windows/$([System.Uri]::EscapeDataString($WindowId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'WindowId', 'Data'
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

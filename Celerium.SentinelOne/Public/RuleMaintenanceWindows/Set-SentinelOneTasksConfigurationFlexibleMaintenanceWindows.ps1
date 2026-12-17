function Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows {
<#
    .SYNOPSIS
        Create Rule Maintenance Window

    .DESCRIPTION
        The Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows cmdlet invokes the POST method of the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows endpoint (Create Rule Maintenance Window)

        Create a rule-level maintenance window owned by the given scope. Created when the rule wizard opens; the window is referenced by id from the policy on save.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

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
        Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows -WhatIf

        Shows the POST request to the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/tasks-configuration/flexible/maintenance-windows
        Required permissions : Upgrade Policy.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RuleMaintenanceWindows/Set-SentinelOneTasksConfigurationFlexibleMaintenanceWindows.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1TasksConfigurationFlexibleMaintenanceWindows')]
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

        $ResourceUri = "/web/api/v2.1/tasks-configuration/flexible/maintenance-windows"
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

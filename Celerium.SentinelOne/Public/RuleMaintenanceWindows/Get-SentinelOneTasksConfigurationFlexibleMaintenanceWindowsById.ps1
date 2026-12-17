function Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById {
<#
    .SYNOPSIS
        Get Rule Maintenance Window

    .DESCRIPTION
        The Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById cmdlet invokes the GET method of the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id} endpoint (Get Rule Maintenance Window)

        Get a rule-level maintenance window by id. Scope-level windows are rejected.

    .PARAMETER WindowId
        Rule maintenance window ID. Example: "['225494730938493804']".

    .PARAMETER TaskType
        Task type. Example: "agents_upgrade".

        Allowed values:
        'agents_upgrade', 'agent_version_change', 'auto_deploy', 'script_execution', 'cis_scan', 'gad', 'forensics_collection'

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById -WindowId '1234567890' -TaskType 'agents_upgrade'

        Returns the result of the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id} endpoint

    .EXAMPLE
        Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById -WindowId '1234567890' -TaskType 'agents_upgrade' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id} endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id}
        Required permissions : Upgrade Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RuleMaintenanceWindows/Get-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1TasksConfigurationFlexibleMaintenanceWindowsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'window_id')]
        [ValidateNotNullOrEmpty()]
        [string]$WindowId,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('agents_upgrade', 'agent_version_change', 'auto_deploy', 'script_execution', 'cis_scan', 'gad', 'forensics_collection')]
        [string]$TaskType,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/tasks-configuration/flexible/maintenance-windows/$([System.Uri]::EscapeDataString($WindowId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'WindowId'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

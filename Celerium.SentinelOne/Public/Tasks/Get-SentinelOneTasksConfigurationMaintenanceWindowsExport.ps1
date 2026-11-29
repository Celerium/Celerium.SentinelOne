function Get-SentinelOneTasksConfigurationMaintenanceWindowsExport {
<#
    .SYNOPSIS
        Export Maintenance Windows as CSV

    .DESCRIPTION
        The Get-SentinelOneTasksConfigurationMaintenanceWindowsExport cmdlet invokes the GET method of the /web/api/v2.1/tasks-configuration/maintenance-windows/export endpoint (Export Maintenance Windows as CSV)

        Export all maintenance window occurrences for a specific scope as CSV. Only supports flexible (policy_payload) maintenance window format. Date range: policies with end dates generate up to that date; policies with no end date generate for 5 years from start date. Returns a CSV file with columns: Date, Start Time, End Time. Maximum report size: 5MB.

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
        Get-SentinelOneTasksConfigurationMaintenanceWindowsExport -TaskType 'agents_upgrade'

        Returns the result of the /web/api/v2.1/tasks-configuration/maintenance-windows/export endpoint

    .EXAMPLE
        Get-SentinelOneTasksConfigurationMaintenanceWindowsExport -TaskType 'agents_upgrade' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/tasks-configuration/maintenance-windows/export endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/tasks-configuration/maintenance-windows/export
        Required permissions : Upgrade Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Tasks/Get-SentinelOneTasksConfigurationMaintenanceWindowsExport.html
#>

    [CmdletBinding()]
    [Alias('Get-S1TasksConfigurationMaintenanceWindowsExport')]
    param (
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

        $ResourceUri = "/web/api/v2.1/tasks-configuration/maintenance-windows/export"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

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

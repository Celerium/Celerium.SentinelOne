function Remove-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById {
<#
    .SYNOPSIS
        Delete Rule Maintenance Window

    .DESCRIPTION
        The Remove-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById cmdlet invokes the DELETE method of the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id} endpoint (Delete Rule Maintenance Window)

        Delete a rule-level maintenance window (abandoned wizard drafts, or after the referencing policy was deleted or switched away from a custom window).

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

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
        Remove-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById -WindowId '1234567890' -TaskType 'agents_upgrade' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/tasks-configuration/flexible/maintenance-windows/{window_id}
        Required permissions : Upgrade Policy.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RuleMaintenanceWindows/Remove-SentinelOneTasksConfigurationFlexibleMaintenanceWindowsById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1TasksConfigurationFlexibleMaintenanceWindowsById')]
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
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

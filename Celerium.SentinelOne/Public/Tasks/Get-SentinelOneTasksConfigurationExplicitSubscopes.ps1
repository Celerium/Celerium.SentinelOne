function Get-SentinelOneTasksConfigurationExplicitSubscopes {
<#
    .SYNOPSIS
        Get Child Scope Task Configuration

    .DESCRIPTION
        The Get-SentinelOneTasksConfigurationExplicitSubscopes cmdlet invokes the GET method of the /web/api/v2.1/tasks-configuration/explicit-subscopes endpoint (Get Child Scope Task Configuration)

        Get the task configuration of child scopes of the given scope, if the tasks are not inherited.

    .PARAMETER TaskType
        Task type. Example: "agents_upgrade".

        Allowed values:
        'agents_upgrade', 'agent_version_change', 'auto_deploy', 'script_execution', 'cis_scan', 'gad', 'forensics_collection'

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'scopeId', 'taskType', 'createdAt', 'userId'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER Query
        Query

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneTasksConfigurationExplicitSubscopes -TaskType 'agents_upgrade'

        Returns the result of the /web/api/v2.1/tasks-configuration/explicit-subscopes endpoint

    .EXAMPLE
        Get-SentinelOneTasksConfigurationExplicitSubscopes -TaskType 'agents_upgrade' -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/tasks-configuration/explicit-subscopes endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneTasksConfigurationExplicitSubscopes -TaskType 'agents_upgrade' -AllResults

        Returns every item from the /web/api/v2.1/tasks-configuration/explicit-subscopes endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/tasks-configuration/explicit-subscopes
        Required permissions : Upgrade Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Tasks/Get-SentinelOneTasksConfigurationExplicitSubscopes.html
#>

    [CmdletBinding()]
    [Alias('Get-S1TasksConfigurationExplicitSubscopes')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [ValidateSet('agents_upgrade', 'agent_version_change', 'auto_deploy', 'script_execution', 'cis_scan', 'gad', 'forensics_collection')]
        [string]$TaskType,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('scopeId', 'taskType', 'createdAt', 'userId')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/tasks-configuration/explicit-subscopes"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

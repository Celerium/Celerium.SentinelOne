function Get-SentinelOneMobileIntegrationIncidents {
<#
    .SYNOPSIS
        Incidents - Get list of incidents

    .DESCRIPTION
        The Get-SentinelOneMobileIntegrationIncidents cmdlet invokes the GET method of the /web/api/v2.1/mobile-integration/incidents endpoint (Incidents - Get list of incidents)

        Incidents - Get list of incidents

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER UserContains
        Include incidents by user email that contain text

    .PARAMETER DeviceIdIn
        Include incidents only of given device ids. Example: "a,b,c,-,1,2,3,-,4,5,6".

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER StatusActionIn
        Include incident only of given status actions. Example: "conditional_access".

        Allowed values:
        'conditional_access', 'user_notified', 'not_mitigated', 'policy_block', 'no_action_taken'

    .PARAMETER IncidentStatusIn
        Include incident only of given incident statuses. Example: "unresolved".

        Allowed values:
        'unresolved', 'in_progress', 'resolved'

    .PARAMETER SeverityIn
        Include incident only of given severities. Example: "low".

        Allowed values:
        'low', 'medium', 'high', 'critical'

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER AnalystVerdictIn
        Include incident only of given analyst verdicts. Example: "true_positive".

        Allowed values:
        'true_positive', 'false_positive', 'suspicious', 'undefined'

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER StatusIn
        Include incident only of given statuses. Example: "not_mitigated".

        Allowed values:
        'not_mitigated', 'mitigated', 'admin_resolved', 'conditional_access'

    .PARAMETER KindIn
        Include incidents only of given kinds. Example: "t,h,r,e,a,t".

        Allowed values:
        'threat', 'alert'

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'reportedTime', 'severity', 'status'

    .PARAMETER DeviceIdContains
        Include incidents by device IDs that contain text

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneMobileIntegrationIncidents

        Returns the result of the /web/api/v2.1/mobile-integration/incidents endpoint

    .EXAMPLE
        Get-SentinelOneMobileIntegrationIncidents -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/mobile-integration/incidents endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneMobileIntegrationIncidents -AllResults

        Returns every item from the /web/api/v2.1/mobile-integration/incidents endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/mobile-integration/incidents
        Required permissions : Mobile Alerts.view, Mobile Threats.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/MobileIntegration/Get-SentinelOneMobileIntegrationIncidents.html
#>

    [CmdletBinding()]
    [Alias('Get-S1MobileIntegrationIncidents')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [Alias('user__contains')]
        [string]$UserContains,

        [Parameter(Mandatory = $false)]
        [Alias('deviceId__in')]
        [string[]]$DeviceIdIn,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [Alias('statusAction__in')]
        [ValidateSet('conditional_access', 'user_notified', 'not_mitigated', 'policy_block', 'no_action_taken')]
        [string[]]$StatusActionIn,

        [Parameter(Mandatory = $false)]
        [Alias('incidentStatus__in')]
        [ValidateSet('unresolved', 'in_progress', 'resolved')]
        [string[]]$IncidentStatusIn,

        [Parameter(Mandatory = $false)]
        [Alias('severity__in')]
        [ValidateSet('low', 'medium', 'high', 'critical')]
        [string[]]$SeverityIn,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [Alias('analystVerdict__in')]
        [ValidateSet('true_positive', 'false_positive', 'suspicious', 'undefined')]
        [string[]]$AnalystVerdictIn,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [Alias('status__in')]
        [ValidateSet('not_mitigated', 'mitigated', 'admin_resolved', 'conditional_access')]
        [string[]]$StatusIn,

        [Parameter(Mandatory = $false)]
        [Alias('kind__in')]
        [ValidateSet('threat', 'alert')]
        [string[]]$KindIn,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'reportedTime', 'severity', 'status')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [Alias('deviceId__contains')]
        [string]$DeviceIdContains,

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

        $ResourceUri = "/web/api/v2.1/mobile-integration/incidents"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'UserContains' = 'user__contains'; 'DeviceIdIn' = 'deviceId__in'; 'StatusActionIn' = 'statusAction__in'; 'IncidentStatusIn' = 'incidentStatus__in'; 'SeverityIn' = 'severity__in'; 'AnalystVerdictIn' = 'analystVerdict__in'; 'StatusIn' = 'status__in'; 'KindIn' = 'kind__in'; 'DeviceIdContains' = 'deviceId__contains' }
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

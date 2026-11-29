function Get-SentinelOneHyperAutomateWorkflows {
<#
    .SYNOPSIS
        List all workflows

    .DESCRIPTION
        The Get-SentinelOneHyperAutomateWorkflows cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflows endpoint (List all workflows)

    .PARAMETER Integrations
        Defines the integrations value

    .PARAMETER TriggerTypes
        Defines the trigger_types value

    .PARAMETER CoreActions
        Defines the core_actions value

    .PARAMETER States
        Defines the states value

    .PARAMETER ScopeIds
        Defines the scope_ids value

    .PARAMETER Limit
        Defines the limit value

        Default value: 10

    .PARAMETER Skip
        Defines the skip value

        Default value: 0

    .PARAMETER IsSnippet
        Defines the is_snippet value

        Default value: False

    .PARAMETER NameContains
        Defines the name__contains value

    .PARAMETER DescriptionContains
        Defines the description__contains value

    .PARAMETER ActionNameContains
        Defines the action_name__contains value

    .PARAMETER NameEq
        Defines the name__eq value

    .PARAMETER Tags
        Defines the tags value

    .PARAMETER SortBy
        Defines the sortBy value

    .PARAMETER SortOrder
        Defines the sortOrder value

    .PARAMETER Cursor
        Base64-url-encoded cursor for cursor-based pagination. Omit on the first request or pass the literal string '"null"'; on subsequent requests, pass the 'pagination.nextCursor' value returned by the previous response. When 'nextCursor' is the literal string '"null"', the end of the result set has been reached.

        Requires 'sortBy' to be set; 'sortBy' and 'sortOrder' (default 'ASC') must match the values used when the cursor was issued, otherwise the request fails with HTTP 400. A malformed cursor returns HTTP 400 'invalid cursor'. The query filters must be preserved across multiple requests fetching subsequent pages.

    .PARAMETER Oversight
        Defines the oversight value

        Default value: True

    .PARAMETER WorkflowIds
        Defines the workflow_ids value

    .PARAMETER GroupIds
        Defines the groupIds value

    .PARAMETER SiteIds
        Defines the siteIds value

    .PARAMETER AccountIds
        Defines the accountIds value

    .PARAMETER Cicdschema
        Defines the cicdschema value

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflows

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflows endpoint

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflows -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflows endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflows -AllResults

        Returns every item from the /web/api/v2.1/hyper-automate/api/public/workflows endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflows
        Required permissions : Hyper Automate.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflows.html
#>

    [CmdletBinding()]
    [Alias('Get-S1HyperAutomateWorkflows')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$Integrations,

        [Parameter(Mandatory = $false)]
        [Alias('trigger_types')]
        [string]$TriggerTypes,

        [Parameter(Mandatory = $false)]
        [Alias('core_actions')]
        [string]$CoreActions,

        [Parameter(Mandatory = $false)]
        [string]$States,

        [Parameter(Mandatory = $false)]
        [Alias('scope_ids')]
        [string]$ScopeIds,

        [Parameter(Mandatory = $false)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [Alias('is_snippet')]
        [bool]$IsSnippet,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [Alias('action_name__contains')]
        [string]$ActionNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('name__eq')]
        [string]$NameEq,

        [Parameter(Mandatory = $false)]
        [string]$Tags,

        [Parameter(Mandatory = $false)]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$Oversight,

        [Parameter(Mandatory = $false)]
        [Alias('workflow_ids')]
        [string]$WorkflowIds,

        [Parameter(Mandatory = $false)]
        [string]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Cicdschema,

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

        $RequestHeaders = @{}

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/workflows"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Cicdschema' -NameMap @{ 'TriggerTypes' = 'trigger_types'; 'CoreActions' = 'core_actions'; 'ScopeIds' = 'scope_ids'; 'IsSnippet' = 'is_snippet'; 'NameContains' = 'name__contains'; 'DescriptionContains' = 'description__contains'; 'ActionNameContains' = 'action_name__contains'; 'NameEq' = 'name__eq'; 'WorkflowIds' = 'workflow_ids' }
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }
        if ($PSBoundParameters.ContainsKey('Cicdschema')) { $RequestHeaders['cicdschema'] = $Cicdschema }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

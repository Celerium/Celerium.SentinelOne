function Get-SentinelOneHyperAutomateWorkflowExecution {
<#
    .SYNOPSIS
        List all workflow executions / Get a workflow execution by its ID

    .DESCRIPTION
        Parameter set [ List ] - The Get-SentinelOneHyperAutomateWorkflowExecution cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflow-execution endpoint (List all workflow executions)

        Parameter set [ ById ] - The Get-SentinelOneHyperAutomateWorkflowExecution cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflow-execution/{workflow_execution_id} endpoint (Get a workflow execution by its ID)

    .PARAMETER TriggerTypes
        Defines the trigger_types value

    .PARAMETER States
        Defines the states value

    .PARAMETER ScopeIds
        Defines the scope_ids value

    .PARAMETER VersionsCount
        Defines the versions_count value

    .PARAMETER CreatedAtGte
        Defines the created_at__gte value

    .PARAMETER CreatedAtLt
        Defines the created_at__lt value

    .PARAMETER Limit
        Defines the limit value

        Default value: 10

    .PARAMETER Skip
        Defines the skip value

        Default value: 0

    .PARAMETER WorkflowNameContains
        Defines the workflow_name__contains value

    .PARAMETER Integrations
        Defines the integrations value

    .PARAMETER WorkflowId
        Defines the workflow_id value

    .PARAMETER IsSnippet
        Defines the is_snippet value

        Default value: False

    .PARAMETER Tags
        Defines the tags value

    .PARAMETER SortBy
        Defines the sortBy value

    .PARAMETER SortOrder
        Defines the sortOrder value

    .PARAMETER Cursor
        Base64-url-encoded cursor for cursor-based pagination. Omit on the first request or pass the literal string '"null"'; on subsequent requests, pass the 'pagination.nextCursor' value returned by the previous response. When 'nextCursor' is the literal string '"null"', the end of the result set has been reached.

        Requires 'sortBy' to be set; 'sortBy' and 'sortOrder' (default 'ASC') must match the values used when the cursor was issued, otherwise the request fails with HTTP 400. A malformed cursor returns HTTP 400 'invalid cursor'. The query filters must be preserved across multiple requests fetching subsequent pages.

    .PARAMETER GroupIds
        Defines the groupIds value

    .PARAMETER SiteIds
        Defines the siteIds value

    .PARAMETER AccountIds
        Defines the accountIds value

    .PARAMETER Cicdschema
        Defines the cicdschema value

    .PARAMETER WorkflowExecutionId
        Defines the workflow_execution_id value

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflowExecution

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-execution endpoint

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflowExecution -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-execution endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflowExecution -AllResults

        Returns every item from the /web/api/v2.1/hyper-automate/api/public/workflow-execution endpoint by following the pagination cursor

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflowExecution -WorkflowExecutionId '00000000-0000-0000-0000-000000000000'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-execution/{workflow_execution_id} endpoint

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflowExecution -WorkflowExecutionId '00000000-0000-0000-0000-000000000000' -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-execution/{workflow_execution_id} endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflow-execution
        Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflow-execution/{workflow_execution_id}
        Required permissions : Hyper Automate.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflowExecution.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-S1HyperAutomateWorkflowExecution', 'Get-SentinelOneHyperAutomateWorkflowExecutionById', 'Get-S1HyperAutomateWorkflowExecutionById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('id', 'workflow_execution_id')]
        [ValidateNotNullOrEmpty()]
        [string]$WorkflowExecutionId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('trigger_types')]
        [string]$TriggerTypes,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$States,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('scope_ids')]
        [string]$ScopeIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('versions_count')]
        [string]$VersionsCount,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('created_at__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('created_at__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [int64]$Limit,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [int64]$Skip,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('workflow_name__contains')]
        [string]$WorkflowNameContains,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Integrations,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('workflow_id')]
        [string]$WorkflowId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Alias('is_snippet')]
        [bool]$IsSnippet,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Tags,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$SortBy,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [string]$Cursor,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [string]$GroupIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [string]$SiteIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [string]$AccountIds,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [string]$Cicdschema,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/workflow-execution/$([System.Uri]::EscapeDataString($WorkflowExecutionId))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'WorkflowExecutionId', 'Cicdschema'
                if ($PSBoundParameters.ContainsKey('Cicdschema')) { $RequestHeaders['cicdschema'] = $Cicdschema }
            }
            default {
                $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/workflow-execution"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Cicdschema' -NameMap @{ 'TriggerTypes' = 'trigger_types'; 'ScopeIds' = 'scope_ids'; 'VersionsCount' = 'versions_count'; 'CreatedAtGte' = 'created_at__gte'; 'CreatedAtLt' = 'created_at__lt'; 'WorkflowNameContains' = 'workflow_name__contains'; 'WorkflowId' = 'workflow_id'; 'IsSnippet' = 'is_snippet' }
                if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }
                if ($PSBoundParameters.ContainsKey('Cicdschema')) { $RequestHeaders['cicdschema'] = $Cicdschema }
            }
        }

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

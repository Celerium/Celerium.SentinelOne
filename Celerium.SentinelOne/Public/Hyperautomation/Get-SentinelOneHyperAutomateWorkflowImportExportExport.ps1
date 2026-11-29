function Get-SentinelOneHyperAutomateWorkflowImportExportExport {
<#
    .SYNOPSIS
        Batch export workflows

    .DESCRIPTION
        The Get-SentinelOneHyperAutomateWorkflowImportExportExport cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export endpoint (Batch export workflows)

    .PARAMETER WorkflowIds
        Defines the workflow_ids value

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

    .PARAMETER NameContains
        Defines the name__contains value

    .PARAMETER DescriptionContains
        Defines the description__contains value

    .PARAMETER NameEq
        Defines the name__eq value

    .PARAMETER Oversight
        Defines the oversight value

        Default value: True

    .PARAMETER Tags
        Defines the tags value

    .PARAMETER GroupIds
        Defines the groupIds value

    .PARAMETER SiteIds
        Defines the siteIds value

    .PARAMETER AccountIds
        Defines the accountIds value

    .PARAMETER Cicdschema
        Defines the cicdschema value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflowImportExportExport

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export endpoint

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflowImportExportExport -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export
        Required permissions : Hyper Automate.workflowsExport

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflowImportExportExport.html
#>

    [CmdletBinding()]
    [Alias('Get-S1HyperAutomateWorkflowImportExportExport')]
    param (
        [Parameter(Mandatory = $false)]
        [Alias('workflow_ids')]
        [string]$WorkflowIds,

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
        [Alias('name__contains')]
        [string]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('description__contains')]
        [string]$DescriptionContains,

        [Parameter(Mandatory = $false)]
        [Alias('name__eq')]
        [string]$NameEq,

        [Parameter(Mandatory = $false)]
        [bool]$Oversight,

        [Parameter(Mandatory = $false)]
        [string]$Tags,

        [Parameter(Mandatory = $false)]
        [string]$GroupIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Cicdschema,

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

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/workflow-import-export/export"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Cicdschema' -NameMap @{ 'WorkflowIds' = 'workflow_ids'; 'TriggerTypes' = 'trigger_types'; 'CoreActions' = 'core_actions'; 'ScopeIds' = 'scope_ids'; 'NameContains' = 'name__contains'; 'DescriptionContains' = 'description__contains'; 'NameEq' = 'name__eq' }
        if ($PSBoundParameters.ContainsKey('Cicdschema')) { $RequestHeaders['cicdschema'] = $Cicdschema }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

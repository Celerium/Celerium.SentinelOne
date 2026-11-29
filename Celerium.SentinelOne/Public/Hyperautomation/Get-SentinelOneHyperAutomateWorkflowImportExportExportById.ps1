function Get-SentinelOneHyperAutomateWorkflowImportExportExportById {
<#
    .SYNOPSIS
        Export workflow

    .DESCRIPTION
        The Get-SentinelOneHyperAutomateWorkflowImportExportExportById cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export/{workflow_id}/{version_id} endpoint (Export workflow)

        Export a specific workflow version.

    .PARAMETER WorkflowId
        Defines the workflow_id value

    .PARAMETER VersionId
        Defines the version_id value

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
        Get-SentinelOneHyperAutomateWorkflowImportExportExportById -WorkflowId '00000000-0000-0000-0000-000000000000' -VersionId '00000000-0000-0000-0000-000000000000'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export/{workflow_id}/{version_id} endpoint

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflowImportExportExportById -WorkflowId '00000000-0000-0000-0000-000000000000' -VersionId '00000000-0000-0000-0000-000000000000' -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export/{workflow_id}/{version_id} endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflow-import-export/export/{workflow_id}/{version_id}
        Required permissions : Hyper Automate.workflowsExport

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflowImportExportExportById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1HyperAutomateWorkflowImportExportExportById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('workflow_id')]
        [ValidateNotNullOrEmpty()]
        [string]$WorkflowId,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [Alias('version_id')]
        [ValidateNotNullOrEmpty()]
        [string]$VersionId,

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

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/workflow-import-export/export/$([System.Uri]::EscapeDataString($WorkflowId))/$([System.Uri]::EscapeDataString($VersionId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'WorkflowId', 'VersionId', 'Cicdschema'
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

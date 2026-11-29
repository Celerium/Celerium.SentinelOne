function Set-SentinelOneHyperAutomateWorkflowsActivation {
<#
    .SYNOPSIS
        Activate a workflow version

    .DESCRIPTION
        The Set-SentinelOneHyperAutomateWorkflowsActivation cmdlet invokes the POST method of the /web/api/v2.1/hyper-automate/api/public/workflows/{workflow_id}/{version_id}/activation endpoint (Activate a workflow version)

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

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

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object)
            Properties: daily_max_executions, dimensions, is_snippet, max_concurrency, notify_to, time_saved, time_saved_unit, timeout, version_description
        - filter (object)
            Properties: type, value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneHyperAutomateWorkflowsActivation -WorkflowId '00000000-0000-0000-0000-000000000000' -VersionId '00000000-0000-0000-0000-000000000000' -WhatIf

        Shows the POST request to the /web/api/v2.1/hyper-automate/api/public/workflows/{workflow_id}/{version_id}/activation endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/hyper-automate/api/public/workflows/{workflow_id}/{version_id}/activation
        Required permissions : Hyper Automate.workflowsActivateDeactivate

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateWorkflowsActivation.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1HyperAutomateWorkflowsActivation')]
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

        $RequestHeaders = @{}
        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/workflows/$([System.Uri]::EscapeDataString($WorkflowId))/$([System.Uri]::EscapeDataString($VersionId))/activation"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'WorkflowId', 'VersionId', 'Cicdschema', 'Data'
        if ($PSBoundParameters.ContainsKey('Cicdschema')) { $RequestHeaders['cicdschema'] = $Cicdschema }
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

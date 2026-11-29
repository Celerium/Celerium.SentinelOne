function Get-SentinelOneHyperAutomateWorkflowExecutionOutputRaw {
<#
    .SYNOPSIS
        Get workflow execution output

    .DESCRIPTION
        The Get-SentinelOneHyperAutomateWorkflowExecutionOutputRaw cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflow-execution/output/{execution_id}/raw endpoint (Get workflow execution output)

    .PARAMETER ExecutionId
        Defines the execution_id value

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
        Get-SentinelOneHyperAutomateWorkflowExecutionOutputRaw -ExecutionId '1234567890'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-execution/output/{execution_id}/raw endpoint

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflowExecutionOutputRaw -ExecutionId '1234567890' -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflow-execution/output/{execution_id}/raw endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflow-execution/output/{execution_id}/raw
        Required permissions : Hyper Automate.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflowExecutionOutputRaw.html
#>

    [CmdletBinding()]
    [Alias('Get-S1HyperAutomateWorkflowExecutionOutputRaw')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'execution_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ExecutionId,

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

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/workflow-execution/output/$([System.Uri]::EscapeDataString($ExecutionId))/raw"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ExecutionId', 'Cicdschema'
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

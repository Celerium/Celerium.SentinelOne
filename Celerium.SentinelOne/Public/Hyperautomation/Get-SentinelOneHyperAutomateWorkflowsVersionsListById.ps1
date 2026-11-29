function Get-SentinelOneHyperAutomateWorkflowsVersionsListById {
<#
    .SYNOPSIS
        List workflow versions

    .DESCRIPTION
        The Get-SentinelOneHyperAutomateWorkflowsVersionsListById cmdlet invokes the GET method of the /web/api/v2.1/hyper-automate/api/public/workflows/versions/list/{workflow_id} endpoint (List workflow versions)

    .PARAMETER WorkflowId
        Defines the workflow_id value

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
        Get-SentinelOneHyperAutomateWorkflowsVersionsListById -WorkflowId '00000000-0000-0000-0000-000000000000'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflows/versions/list/{workflow_id} endpoint

    .EXAMPLE
        Get-SentinelOneHyperAutomateWorkflowsVersionsListById -WorkflowId '00000000-0000-0000-0000-000000000000' -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/hyper-automate/api/public/workflows/versions/list/{workflow_id} endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/hyper-automate/api/public/workflows/versions/list/{workflow_id}
        Required permissions : Hyper Automate.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Get-SentinelOneHyperAutomateWorkflowsVersionsListById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1HyperAutomateWorkflowsVersionsListById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'workflow_id')]
        [ValidateNotNullOrEmpty()]
        [string]$WorkflowId,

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

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/workflows/versions/list/$([System.Uri]::EscapeDataString($WorkflowId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'WorkflowId', 'Cicdschema'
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

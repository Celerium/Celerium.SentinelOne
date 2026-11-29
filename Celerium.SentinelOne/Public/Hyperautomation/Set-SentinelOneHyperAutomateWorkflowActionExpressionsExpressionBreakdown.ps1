function Set-SentinelOneHyperAutomateWorkflowActionExpressionsExpressionBreakdown {
<#
    .SYNOPSIS
        Expression Breakdown

    .DESCRIPTION
        The Set-SentinelOneHyperAutomateWorkflowActionExpressionsExpressionBreakdown cmdlet invokes the POST method of the /web/api/v2.1/hyper-automate/api/public/workflow-action-expressions/{base_action_id}/expression-breakdown endpoint (Expression Breakdown)

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER BaseActionId
        Defines the base_action_id value

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object)
            Properties: expression, loop_context
        - filter (object)
            Properties: type, value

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
        Set-SentinelOneHyperAutomateWorkflowActionExpressionsExpressionBreakdown -BaseActionId '00000000-0000-0000-0000-000000000000' -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/hyper-automate/api/public/workflow-action-expressions/{base_action_id}/expression-breakdown endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/hyper-automate/api/public/workflow-action-expressions/{base_action_id}/expression-breakdown
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateWorkflowActionExpressionsExpressionBreakdown.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1HyperAutomateWorkflowActionExpressionsExpressionBreakdown')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'base_action_id')]
        [ValidateNotNullOrEmpty()]
        [string]$BaseActionId,

        [Parameter(Mandatory = $true)]
        [object]$Data,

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
        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/workflow-action-expressions/$([System.Uri]::EscapeDataString($BaseActionId))/expression-breakdown"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'BaseActionId', 'Cicdschema', 'Data'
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

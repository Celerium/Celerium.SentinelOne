function Set-SentinelOneHyperAutomateWorkflowImportExportImportBatch {
<#
    .SYNOPSIS
        Batch import workflows

    .DESCRIPTION
        The Set-SentinelOneHyperAutomateWorkflowImportExportImportBatch cmdlet invokes the POST method of the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/import/batch endpoint (Batch import workflows)

        Import workflows that have been previously exported from Hyperautomation.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - file (string)
        - filter (string)

    .PARAMETER Cicdschema
        Defines the cicdschema value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneHyperAutomateWorkflowImportExportImportBatch -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/hyper-automate/api/public/workflow-import-export/import/batch endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/hyper-automate/api/public/workflow-import-export/import/batch
        Required permissions : Hyper Automate.workflowsCreateEdit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hyperautomation/Set-SentinelOneHyperAutomateWorkflowImportExportImportBatch.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1HyperAutomateWorkflowImportExportImportBatch')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data,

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

        $ResourceUri = "/web/api/v2.1/hyper-automate/api/public/workflow-import-export/import/batch"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Cicdschema', 'Data'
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

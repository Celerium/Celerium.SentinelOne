function Set-SentinelOneCloudDetectionRulesParseVcs {
<#
    .SYNOPSIS
        Parse VCS Rules and Calculate Diff

    .DESCRIPTION
        The Set-SentinelOneCloudDetectionRulesParseVcs cmdlet invokes the POST method of the /web/api/v2.1/cloud-detection/rules/parse-vcs endpoint (Parse VCS Rules and Calculate Diff)

        Parse a ZIP file from your repository and compare it with the current Detection-as-Code (DAC) rules in the database.
        Send a multipart/form-data request with a file field that contains the ZIP file, and the vcsRepoId, vcsRepoName, and vcsCommitId fields.
        Set mode query parameter for the required operation. In the diff mode (default), the API returns the sync plan that shows the rules to create, update, delete, retain, and import. In the apply mode, the API writes the changes to the database.
        If a rule has deletePolicy: Retain, and the rule is deleted from the repository, DAC stops managing the rule but doesn't delete it in the database.
        A rule with importCustomRuleId fails to import with HTTP 400 if the rule's YAML file doesn't match the existing rule. This prevents unintended changes to a DAC rule.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Mode
        Mode of operation: diff (default) compares with current state, apply persists the changes

        Default value: diff

        Allowed values:
        'diff', 'apply'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneCloudDetectionRulesParseVcs -WhatIf

        Shows the POST request to the /web/api/v2.1/cloud-detection/rules/parse-vcs endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/cloud-detection/rules/parse-vcs
        The multipart/form-data body of this endpoint is not supported by this function
        Required permissions : Custom Rules.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneCloudDetectionRulesParseVcs.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1CloudDetectionRulesParseVcs')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateSet('diff', 'apply')]
        [string]$Mode,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/cloud-detection/rules/parse-vcs"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

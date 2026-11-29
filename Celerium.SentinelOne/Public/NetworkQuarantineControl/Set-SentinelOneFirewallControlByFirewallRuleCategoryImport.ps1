function Set-SentinelOneFirewallControlByFirewallRuleCategoryImport {
<#
    .SYNOPSIS
        Import Rules

    .DESCRIPTION
        The Set-SentinelOneFirewallControlByFirewallRuleCategoryImport cmdlet invokes the POST method of the /web/api/v2.1/firewall-control/{firewall_rule_category}/import endpoint (Import Rules)

        Import Firewall Control rules from an exported JSON file to scopes specified by ID (run "accounts", "sites", "groups", or leave the scope empty and set "tenant" to "true").
        Firewall Control requires Control SKU, in the target and in the source.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER FirewallRuleCategory
        To affect Network Quarantine use network-quarantine

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneFirewallControlByFirewallRuleCategoryImport -FirewallRuleCategory 'Example' -WhatIf

        Shows the POST request to the /web/api/v2.1/firewall-control/{firewall_rule_category}/import endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/firewall-control/{firewall_rule_category}/import
        The multipart/form-data body of this endpoint is not supported by this function
        Required permissions : N/A
        Optional permissions : Firewall Control.manageRulesAndTags, Network Quarantine Control.manageRulesAndTags

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Set-SentinelOneFirewallControlByFirewallRuleCategoryImport.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1FirewallControlByFirewallRuleCategoryImport')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('firewall_rule_category')]
        [ValidateNotNullOrEmpty()]
        [string]$FirewallRuleCategory,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/firewall-control/$([System.Uri]::EscapeDataString($FirewallRuleCategory))/import"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'FirewallRuleCategory'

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

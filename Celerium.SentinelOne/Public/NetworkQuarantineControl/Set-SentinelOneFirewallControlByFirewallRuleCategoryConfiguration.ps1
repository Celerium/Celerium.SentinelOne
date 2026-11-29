function Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration {
<#
    .SYNOPSIS
        Update Configuration

    .DESCRIPTION
        The Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration cmdlet invokes the PUT method of the /web/api/v2.1/firewall-control/{firewall_rule_category}/configuration endpoint (Update Configuration)

        Change the Firewall Control configuration for a given scope.
        To get the ID of a scope, run "accounts", "sites", or "groups". To change the Global configuration, leave the filters empty and set "tenant" to "true". In the Body, you can set if Firewall Control is enabled for the scope, if Location Awareness is enabled, the higher scope from which this scope inherits the configuration ("Global" or a scope ID), whether the lower scopes inherit this configuration, and whether blocked actions are reported.
        Firewall Control requires Control SKU.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER FirewallRuleCategory
        To affect Network Quarantine use network-quarantine

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: enabled, inheritAllFirewallRules, inheritSettings, inheritedFrom, inherits, locationAware, reportBlocked, selectedTags
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration -FirewallRuleCategory 'Example' -WhatIf

        Shows the PUT request to the /web/api/v2.1/firewall-control/{firewall_rule_category}/configuration endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/firewall-control/{firewall_rule_category}/configuration
        Required permissions : N/A
        Optional permissions : Firewall Control.modifySettings(preferencesTab), Network Quarantine Control.modifySettings(preferencesTab), Firewall Control.manageRulesAndTags, Network Quarantine Control.manageRulesAndTags

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Set-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1FirewallControlByFirewallRuleCategoryConfiguration')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('firewall_rule_category')]
        [ValidateNotNullOrEmpty()]
        [string]$FirewallRuleCategory,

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

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/firewall-control/$([System.Uri]::EscapeDataString($FirewallRuleCategory))/configuration"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'FirewallRuleCategory', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

function Set-SentinelOneFirewallControlByFirewallRuleCategoryPut {
<#
    .SYNOPSIS
        Update Firewall Rule

    .DESCRIPTION
        The Set-SentinelOneFirewallControlByFirewallRuleCategoryPut cmdlet invokes the PUT method of the /web/api/v2.1/firewall-control/{firewall_rule_category} endpoint (Update Firewall Rule)

        Change a Firewall Control rule.
        This command requires the rule ID, which you can get from "firewall-control" (see Get Firewall Rules) or "firewall-control/unscoped" (see Get Unscoped Rules).

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER FirewallRuleCategory
        Rule ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: action, application, description, direction, localHost, localPort, location, name, osType, osTypes, protocol, remoteHost, remoteHosts, remotePort, status, tag, tagIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneFirewallControlByFirewallRuleCategoryPut -FirewallRuleCategory 'Example' -WhatIf

        Shows the PUT request to the /web/api/v2.1/firewall-control/{firewall_rule_category} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/firewall-control/{firewall_rule_category}
        Required permissions : N/A
        Optional permissions : Firewall Control.manageRulesAndTags, Network Quarantine Control.manageRulesAndTags

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/FirewallControl/Set-SentinelOneFirewallControlByFirewallRuleCategoryPut.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1FirewallControlByFirewallRuleCategoryPut')]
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

        $ResourceUri = "/web/api/v2.1/firewall-control/$([System.Uri]::EscapeDataString($FirewallRuleCategory))"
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

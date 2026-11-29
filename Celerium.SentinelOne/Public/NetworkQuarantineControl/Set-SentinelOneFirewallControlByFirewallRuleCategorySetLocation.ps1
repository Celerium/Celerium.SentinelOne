function Set-SentinelOneFirewallControlByFirewallRuleCategorySetLocation {
<#
    .SYNOPSIS
        Set Location

    .DESCRIPTION
        The Set-SentinelOneFirewallControlByFirewallRuleCategorySetLocation cmdlet invokes the POST method of the /web/api/v2.1/firewall-control/{firewall_rule_category}/set-location endpoint (Set Location)

        Set location attributes for a Location Aware Firewall Control rule. These rules are applied by Agents only if the network parameters of the endpoint match the properties of the location definition. To get a Location ID, run "locations".
        Firewall Control requires Control SKU.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER FirewallRuleCategory
        To affect Network Quarantine use network-quarantine

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: type, values
        - filter (object) - Filter
            Properties: accountIds, actions, application__contains, applications, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, directions, groupIds, ids, locationIds, name, name__contains, osTypes, protocol__contains, protocols, query, scopes, service__contains, siteIds, statuses, tagIds, tagName__contains, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneFirewallControlByFirewallRuleCategorySetLocation -FirewallRuleCategory 'Example' -WhatIf

        Shows the POST request to the /web/api/v2.1/firewall-control/{firewall_rule_category}/set-location endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/firewall-control/{firewall_rule_category}/set-location
        Required permissions : N/A
        Optional permissions : Firewall Control.manageRulesAndTags, Network Quarantine Control.manageRulesAndTags

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Set-SentinelOneFirewallControlByFirewallRuleCategorySetLocation.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1FirewallControlByFirewallRuleCategorySetLocation')]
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

        $ResourceUri = "/web/api/v2.1/firewall-control/$([System.Uri]::EscapeDataString($FirewallRuleCategory))/set-location"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'FirewallRuleCategory', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

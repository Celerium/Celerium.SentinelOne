function Get-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration {
<#
    .SYNOPSIS
        Get Configuration

    .DESCRIPTION
        The Get-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration cmdlet invokes the GET method of the /web/api/v2.1/firewall-control/{firewall_rule_category}/configuration endpoint (Get Configuration)

        Get the Firewall Control configuration for a given scope.
        To filter the results for a scope:
        * Global - Make sure "tenant" is "true" and no other scope ID is given.
        * Account - Make sure "tenant" is "false" and at least one Account ID is given.
        * Site - Make sure "tenant" is "false" and at least one Site ID is given.
        The response shows if Firewall Control is enabled for the scope, if Location Awareness is enabled, the higher scope from which this scope inherited the configuration, and whether a lower scope inherits this configuration.
        Firewall Control requires Control SKU.

    .PARAMETER FirewallRuleCategory
        To affect Network Quarantine use network-quarantine

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of Group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration -FirewallRuleCategory 'Example'

        Returns the result of the /web/api/v2.1/firewall-control/{firewall_rule_category}/configuration endpoint

    .EXAMPLE
        Get-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration -FirewallRuleCategory 'Example' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/firewall-control/{firewall_rule_category}/configuration endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/firewall-control/{firewall_rule_category}/configuration
        Required permissions : N/A
        Optional permissions : Firewall Control.view, Network Quarantine Control.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Get-SentinelOneFirewallControlByFirewallRuleCategoryConfiguration.html
#>

    [CmdletBinding()]
    [Alias('Get-S1FirewallControlByFirewallRuleCategoryConfiguration')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('firewall_rule_category')]
        [ValidateNotNullOrEmpty()]
        [string]$FirewallRuleCategory,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/firewall-control/$([System.Uri]::EscapeDataString($FirewallRuleCategory))/configuration"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'FirewallRuleCategory'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

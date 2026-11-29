function Set-SentinelOneFirewallControlCopyRules {
<#
    .SYNOPSIS
        Copy Rules

    .DESCRIPTION
        The Set-SentinelOneFirewallControlCopyRules cmdlet invokes the POST method of the /web/api/v2.1/firewall-control/copy-rules endpoint (Copy Rules)

        Copy a set of rules to other scopes.
        In the filter of the body, enter the properties to define the source. In the data field of the body, define the targets by ID. To get a scope ID, run 'accounts', 'sites', or 'groups'.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (array) - Data
        - filter (object) - Filter
            Properties: accountIds, actions, application__contains, applications, createdAt__between, createdAt__gt, createdAt__gte, createdAt__lt, createdAt__lte, directions, groupIds, ids, locationIds, name, name__contains, osTypes, protocol__contains, protocols, query, scopes, service__contains, siteIds, statuses, tagIds, tagName__contains, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneFirewallControlCopyRules -WhatIf

        Shows the POST request to the /web/api/v2.1/firewall-control/copy-rules endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/firewall-control/copy-rules
        Required permissions : N/A
        Optional permissions : Firewall Control.view, Network Quarantine Control.view, Firewall Control.manageRulesAndTags, Network Quarantine Control.manageRulesAndTags

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/FirewallControl/Set-SentinelOneFirewallControlCopyRules.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1FirewallControlCopyRules')]
    param (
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

        $ResourceUri = "/web/api/v2.1/firewall-control/copy-rules"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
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

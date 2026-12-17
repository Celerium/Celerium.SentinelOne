function Get-SentinelOneFirewallControlByFirewallRuleCategoryExport {
<#
    .SYNOPSIS
        Export Rules

    .DESCRIPTION
        The Get-SentinelOneFirewallControlByFirewallRuleCategoryExport cmdlet invokes the GET method of the /web/api/v2.1/firewall-control/{firewall_rule_category}/export endpoint (Export Rules)

        Export Firewall Control rules that match the filter to a JSON file from a scope specified by ID (run "accounts", "sites", "groups", or leave the scope empty and set "tenant" to "true") and import them to another scope (with the "import" command.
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

    .PARAMETER Query
        Free text search on name, tag, application, protocol

    .PARAMETER Scopes
        Return only firewall rules in this scope. Example: "account".

        Allowed values:
        'account', 'site', 'global', 'group'

    .PARAMETER Applications
        Return firewall rules with the filtered firewall class.

    .PARAMETER Name
        Return firewall rules with the filtered name.

    .PARAMETER Protocols
        Return firewall rules with the filtered protocols.

    .PARAMETER OsTypes
        Return firewall rules with the filtered os_type. Example: "windows_legacy".

        Allowed values:
        'windows_legacy', 'macos', 'linux', 'windows'

    .PARAMETER Directions
        Return firewall rules with the filtered directions. Example: "any".

        Allowed values:
        'any', 'inbound', 'outbound'

    .PARAMETER Actions
        Return firewall rules with the filtered action. Example: "Allow".

        Allowed values:
        'Allow', 'Block'

    .PARAMETER Statuses
        Return firewall rules with the filtered status. Example: "Enabled".

        Allowed values:
        'Enabled', 'Disabled'

    .PARAMETER CreatedAtLt
        Return firewall rules created before this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGt
        Return firewall rules created after this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtLte
        Return firewall rules created before or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtGte
        Return firewall rules created after or at this timestamp. Example: "2018-02-27T04:49:26.257525Z".

    .PARAMETER CreatedAtBetween
        Return firewall rules created within this range (inclusive). Example: "1514978764288-1514978999999".

    .PARAMETER Ids
        List of ids to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER LocationIds
        Filter by associated locations. Example: "225494730938493804,225494730938493915".

    .PARAMETER TagIds
        Filter by associated tags. Example: "225494730938493804,225494730938493915".

    .PARAMETER NameContains
        Free-text filter by the Rule name (supports multiple values)

    .PARAMETER TagNameContains
        Free-text filter by the Tag name (supports multiple values)

    .PARAMETER ApplicationContains
        Free-text filter by application (supports multiple values)

    .PARAMETER ProtocolContains
        Free-text filter by protocol (supports multiple values)

    .PARAMETER ServiceContains
        Free-text filter by service (supports multiple values)

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneFirewallControlByFirewallRuleCategoryExport -FirewallRuleCategory 'Example'

        Returns the result of the /web/api/v2.1/firewall-control/{firewall_rule_category}/export endpoint

    .EXAMPLE
        Get-SentinelOneFirewallControlByFirewallRuleCategoryExport -FirewallRuleCategory 'Example' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/firewall-control/{firewall_rule_category}/export endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/firewall-control/{firewall_rule_category}/export
        Required permissions : N/A
        Optional permissions : Firewall Control.view, Network Quarantine Control.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkQuarantineControl/Get-SentinelOneFirewallControlByFirewallRuleCategoryExport.html
#>

    [CmdletBinding()]
    [Alias('Get-S1FirewallControlByFirewallRuleCategoryExport')]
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
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('account', 'site', 'global', 'group')]
        [string[]]$Scopes,

        [Parameter(Mandatory = $false)]
        [string[]]$Applications,

        [Parameter(Mandatory = $false)]
        [string]$Name,

        [Parameter(Mandatory = $false)]
        [string[]]$Protocols,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows_legacy', 'macos', 'linux', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('any', 'inbound', 'outbound')]
        [string[]]$Directions,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Allow', 'Block')]
        [string[]]$Actions,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Enabled', 'Disabled')]
        [string[]]$Statuses,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lt')]
        [string]$CreatedAtLt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gt')]
        [string]$CreatedAtGt,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__lte')]
        [string]$CreatedAtLte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__gte')]
        [string]$CreatedAtGte,

        [Parameter(Mandatory = $false)]
        [Alias('createdAt__between')]
        [string]$CreatedAtBetween,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$LocationIds,

        [Parameter(Mandatory = $false)]
        [string[]]$TagIds,

        [Parameter(Mandatory = $false)]
        [Alias('name__contains')]
        [string[]]$NameContains,

        [Parameter(Mandatory = $false)]
        [Alias('tagName__contains')]
        [string[]]$TagNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('application__contains')]
        [string[]]$ApplicationContains,

        [Parameter(Mandatory = $false)]
        [Alias('protocol__contains')]
        [string[]]$ProtocolContains,

        [Parameter(Mandatory = $false)]
        [Alias('service__contains')]
        [string[]]$ServiceContains,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/firewall-control/$([System.Uri]::EscapeDataString($FirewallRuleCategory))/export"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'FirewallRuleCategory' -NameMap @{ 'CreatedAtLt' = 'createdAt__lt'; 'CreatedAtGt' = 'createdAt__gt'; 'CreatedAtLte' = 'createdAt__lte'; 'CreatedAtGte' = 'createdAt__gte'; 'CreatedAtBetween' = 'createdAt__between'; 'NameContains' = 'name__contains'; 'TagNameContains' = 'tagName__contains'; 'ApplicationContains' = 'application__contains'; 'ProtocolContains' = 'protocol__contains'; 'ServiceContains' = 'service__contains' }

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

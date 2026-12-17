function Set-SentinelOneDetectionLibraryPlatformRulesEnable {
<#
    .SYNOPSIS
        Enable a Managed Detection Rule

    .DESCRIPTION
        The Set-SentinelOneDetectionLibraryPlatformRulesEnable cmdlet invokes the PUT method of the /web/api/v2.1/detection-library/platform-rules/enable endpoint (Enable a Managed Detection Rule)

        Enable a Managed Detection Rule creates a new rule and activates it.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - activeResponse (boolean) - The active response status for the rule.
        - attackSurfaces (array) - To filter by attack surfaces associated with the rule.
        - categories (array) - Categories
        - description__contains (string) - To filter by a substring of the rule description
        - excludeIds (array) - List of entity ids to exclude from select_all
        - exclusionIds (array) - Detection Exclusions to attach to the targeted platform rules, which must all already be enabled at this scope. Omitted: attachments unchanged. Empty list: d...
        - hideQuery (string) - To filter by hideQuery of the rule params.
        - labels (array) - To filter by labels.
        - mdrCoverage (array) - To filter by MDR coverage labels associated with the rule.
        - mitreTactics (array) - To filter by sources associated with the rule.
        - name__contains (string) - To filter by a substring of the rule name
        - networkQuarantine (boolean) - True if the network quarantine is on.
        - platformRuleIds (array) - platform rule ids
        - query (array) - Free-text filter by All fields(name, description, query content). You can enter multiple values, separated by commas.
        - ruleNameSubstring (string) - To filter by a substring of the rule name
        - s1ql__contains (string) - To filter by a substring of the query content
        - scopeId (string) - The Account, Site, or Group ID, depending on the scope. Null if the scope is Global.
        - scopeLevel (string) - To filter by scope, enter one or more scopes, separated by commas.
        - severities (array) - Severities
        - sources (array) - To filter by sources associated with the rule.
        - statusReasons (array) - To filter by the rule status reason (matches rules whose status reason is any of the given values).
        - statuses (array) - Statuses
        - tags (array) - To filter by tags associated with the rule.
        - treatAsThreat (string) - Defines the Treat as a threat auto response. Undefined, Suspicious, or Malicious.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneDetectionLibraryPlatformRulesEnable -WhatIf

        Shows the PUT request to the /web/api/v2.1/detection-library/platform-rules/enable endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/detection-library/platform-rules/enable
        Required permissions : Custom Rules.manage
        Optional permissions : Threats.markSuspicious, Threats.markThreat, Endpoints.disconnectFromNetwork

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneDetectionLibraryPlatformRulesEnable.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1DetectionLibraryPlatformRulesEnable')]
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

        $ResourceUri = "/web/api/v2.1/detection-library/platform-rules/enable"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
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

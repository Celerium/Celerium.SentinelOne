function Set-SentinelOneCloudDetectionRulesById {
<#
    .SYNOPSIS
        Update Rule

    .DESCRIPTION
        The Set-SentinelOneCloudDetectionRulesById cmdlet invokes the PUT method of the /web/api/v2.1/cloud-detection/rules/{rule_id} endpoint (Update Rule)

        Change a Custom Detection rule.
        This command requires the rule ID. (See Get Rules).

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER RuleId
        The Rule ID in the URL path. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: coolOffSettings, correlationParams, description, entityMappings, exclusionIds, expiration, expirationMode, hideLogic, id, name, networkQuarantine, queryLang, queryType, s1ql, scheduledParams, severity, status, templateRuleId, treatAsThreat, uebaParams
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneCloudDetectionRulesById -RuleId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/cloud-detection/rules/{rule_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/cloud-detection/rules/{rule_id}
        Required permissions : Custom Rules.manage
        Optional permissions : Threats.markSuspicious, Threats.markThreat, Endpoints.disconnectFromNetwork

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneCloudDetectionRulesById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1CloudDetectionRulesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'rule_id')]
        [ValidateNotNullOrEmpty()]
        [string]$RuleId,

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

        $ResourceUri = "/web/api/v2.1/cloud-detection/rules/$([System.Uri]::EscapeDataString($RuleId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'RuleId', 'Data'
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

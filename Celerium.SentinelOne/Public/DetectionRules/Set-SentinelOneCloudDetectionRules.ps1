function Set-SentinelOneCloudDetectionRules {
<#
    .SYNOPSIS
        Create Rule

    .DESCRIPTION
        The Set-SentinelOneCloudDetectionRules cmdlet invokes the POST method of the /web/api/v2.1/cloud-detection/rules endpoint (Create Rule)

        Create a Custom Detection Rule for a scope specified by ID. To get the ID, run "accounts", "sites", "groups", or set "tenant" to "true" for Global.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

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
        Set-SentinelOneCloudDetectionRules -WhatIf

        Shows the POST request to the /web/api/v2.1/cloud-detection/rules endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/cloud-detection/rules
        Required permissions : Custom Rules.manage
        Optional permissions : Threats.markSuspicious, Threats.markThreat, Endpoints.disconnectFromNetwork

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneCloudDetectionRules.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1CloudDetectionRules')]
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

        $ResourceUri = "/web/api/v2.1/cloud-detection/rules"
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

function Set-SentinelOneCloudDetectionRulesDisable {
<#
    .SYNOPSIS
        Disable Rules

    .DESCRIPTION
        The Set-SentinelOneCloudDetectionRulesDisable cmdlet invokes the PUT method of the /web/api/v2.1/cloud-detection/rules/disable endpoint (Disable Rules)

        Disable Custom Detection Rules based on a filter.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filter
            Properties: accountIds, activeResponse, attackSurfaces, categories, createdAt__between, createdAt__gte, createdAt__lte, creator__contains, descriptionSubstring, description__contains, excludeIds, exclusionIds, expirationMode, expired, filterBy, groupIds, hideQuery, ids, labels, mitreTactics, nameSubstring, name__contains, platformRuleIds, query, queryLang, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneCloudDetectionRulesDisable -WhatIf

        Shows the PUT request to the /web/api/v2.1/cloud-detection/rules/disable endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/cloud-detection/rules/disable
        Required permissions : Custom Rules.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Set-SentinelOneCloudDetectionRulesDisable.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1CloudDetectionRulesDisable')]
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

        $ResourceUri = "/web/api/v2.1/cloud-detection/rules/disable"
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

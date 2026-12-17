function Remove-SentinelOneCloudDetectionRules {
<#
    .SYNOPSIS
        Delete Rules

    .DESCRIPTION
        The Remove-SentinelOneCloudDetectionRules cmdlet invokes the DELETE method of the /web/api/v2.1/cloud-detection/rules endpoint (Delete Rules)

        Deletes Custom Detection Rules that match a filter.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filter
            Properties: accountIds, activeResponse, attackSurfaces, categories, createdAt__between, createdAt__gte, createdAt__lte, creator__contains, descriptionSubstring, description__contains, excludeIds, exclusionIds, expirationMode, expired, filterBy, groupIds, hideQuery, ids, labels, mitreTactics, nameSubstring, name__contains, platformRuleIds, query, queryLang, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneCloudDetectionRules -WhatIf

        Shows the DELETE request to the /web/api/v2.1/cloud-detection/rules endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/cloud-detection/rules
        Required permissions : Custom Rules.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DetectionRules/Remove-SentinelOneCloudDetectionRules.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1CloudDetectionRules')]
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
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

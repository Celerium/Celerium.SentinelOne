function Remove-SentinelOneLogCollectionRules {
<#
    .SYNOPSIS
        Delete log collection rules

    .DESCRIPTION
        The Remove-SentinelOneLogCollectionRules cmdlet invokes the DELETE method of the /web/api/v2.1/log-collection/rules endpoint (Delete log collection rules)

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filter
            Properties: accountIds, agentType, agentTypes, collectionPath, collectionPathOrChannel, collectionPathOrChannel__contains, collectionPath__contains, collectionPaths, collectionPathsOrChannel, collectionTags, collectionTags__contains, collectionType, collectionTypes, configurationType, configurationTypes, createdAt__between, createdBy__contains, description__contains, enabled, eventIds, eventIds__contains, excludedIds, excludedLogs__contains, excludedTags, excludedTags__contains, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneLogCollectionRules -WhatIf

        Shows the DELETE request to the /web/api/v2.1/log-collection/rules endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/log-collection/rules
        Required permissions : Log Collection Rules.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Remove-SentinelOneLogCollectionRules.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1LogCollectionRules')]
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

        $ResourceUri = "/web/api/v2.1/log-collection/rules"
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

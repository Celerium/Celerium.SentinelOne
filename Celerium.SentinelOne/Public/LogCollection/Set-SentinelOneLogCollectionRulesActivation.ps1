function Set-SentinelOneLogCollectionRulesActivation {
<#
    .SYNOPSIS
        Change activation status of log collection rules

    .DESCRIPTION
        The Set-SentinelOneLogCollectionRulesActivation cmdlet invokes the POST method of the /web/api/v2.1/log-collection/rules/activation endpoint (Change activation status of log collection rules)

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: activate
        - filter (object) - Filter
            Properties: accountIds, agentType, agentTypes, collectionPath, collectionPathOrChannel, collectionPathOrChannel__contains, collectionPath__contains, collectionPaths, collectionPathsOrChannel, collectionTags, collectionTags__contains, collectionType, collectionTypes, configurationType, configurationTypes, createdAt__between, createdBy__contains, description__contains, enabled, eventIds, eventIds__contains, excludedIds, excludedLogs__contains, excludedTags, excludedTags__contains, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneLogCollectionRulesActivation -WhatIf

        Shows the POST request to the /web/api/v2.1/log-collection/rules/activation endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/log-collection/rules/activation
        Required permissions : Log Collection Rules.activate

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Set-SentinelOneLogCollectionRulesActivation.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1LogCollectionRulesActivation')]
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

        $ResourceUri = "/web/api/v2.1/log-collection/rules/activation"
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

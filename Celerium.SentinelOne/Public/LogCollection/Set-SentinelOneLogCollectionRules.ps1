function Set-SentinelOneLogCollectionRules {
<#
    .SYNOPSIS
        Create a log collection rule

    .DESCRIPTION
        The Set-SentinelOneLogCollectionRules cmdlet invokes the POST method of the /web/api/v2.1/log-collection/rules endpoint (Create a log collection rule)

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - agentType (string) - Agent type
        - description (string) - Description
        - k8sParams (object) - K8s params
            Properties: collectionTags, excludedTags, logPrefix, parser
        - linuxParams (object) - Linux params
            Properties: collectionPath, excludedLogs, logPrefix, parser
        - macosParams (object) - Macos params
            Properties: collectionPath, collectionType, configurationType, debugLogs, excludedLogs, infoLogs, logPrefix, parser
        - name (string) - Name
        - scopeId (integer) - Scope id
        - scopeLevel (string) - Scope level
        - windowsParams (object) - Windows params
            Properties: allEvents, collectXml, collectionPathOrChannel, collectionType, eventIds, excludedLogs, levelsAndProviders, logPrefix, parser, rawXml

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneLogCollectionRules -WhatIf

        Shows the POST request to the /web/api/v2.1/log-collection/rules endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/log-collection/rules
        Required permissions : Log Collection Rules.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Set-SentinelOneLogCollectionRules.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1LogCollectionRules')]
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

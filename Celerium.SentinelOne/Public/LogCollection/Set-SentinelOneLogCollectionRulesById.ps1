function Set-SentinelOneLogCollectionRulesById {
<#
    .SYNOPSIS
        Update a log collection rule

    .DESCRIPTION
        The Set-SentinelOneLogCollectionRulesById cmdlet invokes the PUT method of the /web/api/v2.1/log-collection/rules/{rule_id} endpoint (Update a log collection rule)

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER RuleId
        Rule id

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
        Set-SentinelOneLogCollectionRulesById -RuleId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/log-collection/rules/{rule_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/log-collection/rules/{rule_id}
        Required permissions : Log Collection Rules.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Set-SentinelOneLogCollectionRulesById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1LogCollectionRulesById')]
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

        $ResourceUri = "/web/api/v2.1/log-collection/rules/$([System.Uri]::EscapeDataString($RuleId))"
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

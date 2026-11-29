function Set-SentinelOneRangerTags {
<#
    .SYNOPSIS
        Change Device Tags

    .DESCRIPTION
        The Set-SentinelOneRangerTags cmdlet invokes the POST method of the /web/api/v2.1/ranger/tags endpoint (Change Device Tags)

        Change the device tags.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (array) - Data
        - filter (object) - Filter
            Properties: accountIds, agentIds, deviceFunction__contains, deviceReviews, deviceType, deviceTypes, discoveryMethods, domains, externalIp, externalIp__contains, firstSeen__between, firstSeen__gt, firstSeen__gte, firstSeen__lt, firstSeen__lte, gatewayMacAddress, gatewayMacAddress__contains, hasUserLabel, hostnames, hostnames__contains, ids, knownFingerprintingData, lastSeen__between, lastSeen__gt, lastSeen__gte, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRangerTags -WhatIf

        Shows the POST request to the /web/api/v2.1/ranger/tags endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/ranger/tags
        Required permissions : Ranger.manageDeviceTags

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Set-SentinelOneRangerTags.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RangerTags')]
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

        $ResourceUri = "/web/api/v2.1/ranger/tags"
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

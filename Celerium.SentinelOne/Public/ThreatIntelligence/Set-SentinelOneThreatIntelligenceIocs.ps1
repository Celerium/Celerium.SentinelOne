function Set-SentinelOneThreatIntelligenceIocs {
<#
    .SYNOPSIS
        Create IOCs

    .DESCRIPTION
        The Set-SentinelOneThreatIntelligenceIocs cmdlet invokes the POST method of the /web/api/v2.1/threat-intelligence/iocs endpoint (Create IOCs)

        Add an IoC to the Threat Intelligence database.
        These values under data are required fields: "source", "type", "value", and "method".
        "Type" and "method" must be in upper case.
        The "validUntil" field is mandatory, and must contain a date, for example, 2021-03-20 09:14:47.779000. "validUntil" determines when the IOC expires.
        If the expiration date ("validUntil") is left blank, by default it will be the upload date plus a default offset value:
        - 14 days for IPs
        - 90 days for URLs and domains
        - 180 days for file hashes (SHA1, SHA256, and MD5)
        The maximum offset values allowed are:
        - 30 days for IPs
        - 180 days for URLs and Domains
        - 180 days for hashes (SHA1, SHA256, and MD5)
        The upload date is when the API gets a request to create an IOC.
        If the expiration date is later than the upload date plus the the maximum offset value allowed, it will be adjusted to the upload date plus the maximum offset value allowed.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (array) - Data
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneThreatIntelligenceIocs -WhatIf

        Shows the POST request to the /web/api/v2.1/threat-intelligence/iocs endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/threat-intelligence/iocs
        Required permissions : Threat Intelligence.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Set-SentinelOneThreatIntelligenceIocs.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ThreatIntelligenceIocs')]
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

        $ResourceUri = "/web/api/v2.1/threat-intelligence/iocs"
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

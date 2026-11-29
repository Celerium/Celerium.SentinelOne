function Set-SentinelOneThreatIntelligenceIocsStix {
<#
    .SYNOPSIS
        Create IOCs from STIX bundle

    .DESCRIPTION
        The Set-SentinelOneThreatIntelligenceIocsStix cmdlet invokes the POST method of the /web/api/v2.1/threat-intelligence/iocs/stix endpoint (Create IOCs from STIX bundle)

        Add IOCs to the Threat Intelligence database from a STIX 2.1 bundle. The API will transform STIX indicators into Threat Intelligence IOCs.
        Must be a valid STIX 2.1 bundle containing indicator objects
        Each indicator object should have a valid STIX pattern for one of these types:
        -File hashes: [file:hashes.MD5 = ...], [file:hashes.SHA-1 = ...], [file:hashes.SHA-256 = ...]
        -IP addresses: [ipv4-addr:value = ...]
        -Domains: [domain-name:value = ...]
        -URLs: [url:value = ...]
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
        The API will also process these optional STIX relationships if present:
        -Threat Actors (names and types)
        -Malware names
        -Campaign names
        -Intrusion Sets
        Other stix objects, or indicators with unsupported stix pattern, will be ignored.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - bundle (object) - Bundle
            Properties: objects
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneThreatIntelligenceIocsStix -WhatIf

        Shows the POST request to the /web/api/v2.1/threat-intelligence/iocs/stix endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/threat-intelligence/iocs/stix
        Required permissions : Threat Intelligence.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Set-SentinelOneThreatIntelligenceIocsStix.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ThreatIntelligenceIocsStix')]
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

        $ResourceUri = "/web/api/v2.1/threat-intelligence/iocs/stix"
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

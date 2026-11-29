function Remove-SentinelOneThreatIntelligenceIocs {
<#
    .SYNOPSIS
        Delete IOCs

    .DESCRIPTION
        The Remove-SentinelOneThreatIntelligenceIocs cmdlet invokes the DELETE method of the /web/api/v2.1/threat-intelligence/iocs endpoint (Delete IOCs)

        Delete an IoC from the Threat Intelligence database that matches a filter using the accountID and one other field.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filter
            Properties: accountIds, batchId, campaignNames__in, category__in, creationTime__gt, creationTime__gte, creationTime__lt, creationTime__lte, creator__contains, description__contains, externalId, labels__in, malwareNames__in, name__contains, severity, siteIds, source, tenant, threatActorTypes__in, threatActors__in, type, updatedAt__gt, updatedAt__gte, updatedAt__lt, updatedAt__lte, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneThreatIntelligenceIocs -WhatIf

        Shows the DELETE request to the /web/api/v2.1/threat-intelligence/iocs endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/threat-intelligence/iocs
        Required permissions : Threat Intelligence.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Remove-SentinelOneThreatIntelligenceIocs.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1ThreatIntelligenceIocs')]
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

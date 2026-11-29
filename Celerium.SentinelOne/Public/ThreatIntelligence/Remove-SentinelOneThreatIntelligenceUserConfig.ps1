function Remove-SentinelOneThreatIntelligenceUserConfig {
<#
    .SYNOPSIS
        Delete Threat Intelligence user config

    .DESCRIPTION
        The Remove-SentinelOneThreatIntelligenceUserConfig cmdlet invokes the DELETE method of the /web/api/v2.1/threat-intelligence/user-config endpoint (Delete Threat Intelligence user config)

        Delete Threat Intelligence user config that match the filter.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - accountIds (array) - List of Account IDs to filter by
        - siteIds (array) - List of Site IDs to filter by
        - tenant (boolean) - Indicates a tenant scope request

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneThreatIntelligenceUserConfig -WhatIf

        Shows the DELETE request to the /web/api/v2.1/threat-intelligence/user-config endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/threat-intelligence/user-config
        Required permissions : Threat Intelligence.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ThreatIntelligence/Remove-SentinelOneThreatIntelligenceUserConfig.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1ThreatIntelligenceUserConfig')]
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

        $ResourceUri = "/web/api/v2.1/threat-intelligence/user-config"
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

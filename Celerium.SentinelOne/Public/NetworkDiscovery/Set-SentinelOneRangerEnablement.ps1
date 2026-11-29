function Set-SentinelOneRangerEnablement {
<#
    .SYNOPSIS
        Change Network Discovery or Unprotected Endpoints Discovery Features

    .DESCRIPTION
        The Set-SentinelOneRangerEnablement cmdlet invokes the POST method of the /web/api/v2.1/ranger/enablement endpoint (Change Network Discovery or Unprotected Endpoints Discovery Features)

        [DEPRECATED] Use the Update Account, Get Account, Get Sites, or the Update Site Add-ons APIs instead.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: rangerEnabled, rangerProEnabled, roguesEnabled
        - filter (object) - Filter
            Properties: accountIds, activeAgents, activeAgents__between, activeAgents__gt, activeAgents__gte, activeAgents__lt, activeAgents__lte, groupIds, id, ids, rangerEnabled, rangerProEnabled, roguesEnabled, siteIds, siteName, siteName__contains, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRangerEnablement -WhatIf

        Shows the POST request to the /web/api/v2.1/ranger/enablement endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/ranger/enablement
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Set-SentinelOneRangerEnablement.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RangerEnablement')]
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

        $ResourceUri = "/web/api/v2.1/ranger/enablement"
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

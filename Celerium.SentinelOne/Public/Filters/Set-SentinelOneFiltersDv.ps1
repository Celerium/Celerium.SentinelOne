function Set-SentinelOneFiltersDv {
<#
    .SYNOPSIS
        [DEPRECATED] Save Deep Visibility Filter

    .DESCRIPTION
        The Set-SentinelOneFiltersDv cmdlet invokes the POST method of the /web/api/v2.1/filters/dv endpoint ([DEPRECATED] Save Deep Visibility Filter)

        Save a Deep Visibility query with data as a filter, to get notifications of specific events sent to named recipients on a given frequency. The recipients must be Console users with permissions on the scope of the query. Notifications are sent through email: you must have an SMTP server configured in the SentinelOne solution (/settings/smtp see Set SMTP Settings).
        Deep Visibility requires a Complete SKU.

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: filterFields, frequency, name, notifications, recipients
        - filter (object) - Filter
            Properties: accountIds, groupIds, scope_level, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneFiltersDv -WhatIf

        Shows the POST request to the /web/api/v2.1/filters/dv endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/filters/dv
        Required permissions : Deep Visibility.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Filters/Set-SentinelOneFiltersDv.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1FiltersDv')]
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

        $ResourceUri = "/web/api/v2.1/filters/dv"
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

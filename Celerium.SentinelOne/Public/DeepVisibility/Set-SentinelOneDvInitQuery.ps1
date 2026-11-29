function Set-SentinelOneDvInitQuery {
<#
    .SYNOPSIS
        [DEPRECATED] Create Query and Get QueryId

    .DESCRIPTION
        The Set-SentinelOneDvInitQuery cmdlet invokes the POST method of the /web/api/v2.1/dv/init-query endpoint ([DEPRECATED] Create Query and Get QueryId)

        Start a Deep Visibility Query and get the queryId. You can use the queryId for other commands, such as Get Events and Get Query Status. For complete query syntax, see Query Syntax in the Knowledge Base (community.sentinelone.com) or the Console Help. Only SentinelOne Deep Visibility Query Language (S1QL 1.0) syntax is supported. SentinelOne Deep Visibility extends the ActiveEDR capabilities, with full visibility into endpoint data and threat hunting. Its kernel-based monitoring searches across endpoints for all indicators of compromise (IOC).
        Note: From Management version Rio (February 2022) the default of "isVerbose" is "false" instead of "true".
        Deep Visibility requires Complete SKU.

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - accountIds (array) - List of Account IDs to filter by
        - fromDate (string) - Events created after this timestamp
        - isVerbose (boolean) - Show all fields or just priority fields
        - limit (integer) - Limit number of returned items (1-100000)
        - query (string) - Events matching the query search term will be returned
        - queryType (array) - Query Search Type - only one is allowed
        - siteIds (array) - List of Site IDs to filter by
        - timeFrame (string) - Time frame that the query was performed on, when omitted defaults to "Last 48 Hours"
        - toDate (string) - Events created before or at this timestamp

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneDvInitQuery -WhatIf

        Shows the POST request to the /web/api/v2.1/dv/init-query endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/dv/init-query
        Required permissions : SDL Data.viewEdr

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Set-SentinelOneDvInitQuery.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1DvInitQuery')]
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

        $ResourceUri = "/web/api/v2.1/dv/init-query"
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

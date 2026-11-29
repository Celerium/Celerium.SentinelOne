function Set-SentinelOneSdlQueries {
<#
    .SYNOPSIS
        Launch a query

    .DESCRIPTION
        The Set-SentinelOneSdlQueries cmdlet invokes the POST method of the /sdl/v2/api/queries endpoint (Launch a query)

        Returns a 'QueryResult' containing the query identifier, status, and, if the query completes immediately, the full result set in the 'data' field. If the query is still processing, the 'data' field will be null. Use the returned query id to poll the query via GET '/v2/api/queries/{id}' until results are available.
        Log queries have a default limit of 1000 events but by paginating can be used to return essentially unlimited results. Power query results are subject to the standard power query limits on row count and memory consumption. A successful response will also include a 'X-Dataset-Query-Forward-Tag' header that must be applied to the subsequent Poll and Delete requests for routing.
        Authorization is accomplished via a Bearer service token in the request header. Service user tokens are not tied to a specific physical user. Learn more about service users here: https://community.sentinelone.com/s/article/000005290.
        Due to limitations, clicking "Run on console" may not work as expected, and the "Body Sample" may not be accurate because of polymorphism in the body. Refer to the "Body Schema" instead. Only one set of attributes like 'log' or 'pq' should be supplied, depending on the specified 'queryType'.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - accountIds (array) - List of account ids to query. We do not currently support a corresponding siteIds parameter. You can instead supply siteIds as part of the query filter, like...
        - distribution (object) - Attributes specific to the 'DISTRIBUTION' query type.
            Properties: facet, filter
        - endTime (string) - Specifies end of the time range to query, using the same syntax as the Start and End fields in the query UI. You can also supply a simple timestamp, measured...
        - facetValues (object) - Attributes specific to the 'FACET_VALUES' query type.
            Properties: determineNumeric, filter, maxValues, name
        - log (object) - Attributes specific to the 'LOG' query type.
            Properties: ascending, cursor, exclusive, filter, limit
        - plot (object) - Attributes specific to the 'PLOT' query type.
            Properties: autoAggregate, autoAlign, breakdownFacet, expression, filter, frequency, sliceWidth, slices
        - pq (object) - Attributes specific to the 'PQ' query type.
            Properties: frequency, query, resultType
        - queryPriority (string) - Specifies the execution priority for this query; defaults to "LOW". Use "LOW" for background operations where a delay of a second or so is acceptable.LOW-pri...
        - queryType (string) - Specifies the type of query to launch.* 'LOG': Fetch a time-ordered list of matching events, with support for pagination.* 'TOP_FACETS': Find the top facets ...
        - scheme (string) - When set to 'edr', field names in queries are validated against the EDR schema. Queries referencing unknown field names are rejected with HTTP 400. When omit...
        - startTime (string) - Specifies start of the time range to query, using the same syntax as the Start and End fields in the query UI.You can also supply a simple timestamp, measure...
        - tenant (boolean) - Controls the scope of the query across accessible data.
        - topFacets (object) - Attributes specific to the 'TOP_FACETS' query type.
            Properties: determineNumeric, filter, numFacetsToReturn, numValuesToReturnPerFacet

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSdlQueries -WhatIf

        Shows the POST request to the /sdl/v2/api/queries endpoint without sending it

    .NOTES
        Endpoint : POST /sdl/v2/api/queries
        Required permissions : Skylight Query API.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/LongRunningQuery/Set-SentinelOneSdlQueries.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SdlQueries')]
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

        $ResourceUri = "/sdl/v2/api/queries"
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

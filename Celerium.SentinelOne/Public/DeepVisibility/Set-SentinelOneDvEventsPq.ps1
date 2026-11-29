function Set-SentinelOneDvEventsPq {
<#
    .SYNOPSIS
        [DEPRECATED] Create a Power Query and Get QueryId

    .DESCRIPTION
        The Set-SentinelOneDvEventsPq cmdlet invokes the POST method of the /web/api/v2.1/dv/events/pq endpoint ([DEPRECATED] Create a Power Query and Get QueryId)

        Start a Deep Visibility Power Query, get back status and potential results (ping afterwards using the queryId if query has not finished)

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - accountIds (array) - List of Account IDs to filter by
        - fromDate (string) - Events created after this timestamp
        - limit (integer) - Limit number of returned items (1-100000)
        - query (string) - Events matching the query search term will be returned
        - siteIds (array) - List of Site IDs to filter by
        - toDate (string) - Events created before or at this timestamp

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneDvEventsPq -WhatIf

        Shows the POST request to the /web/api/v2.1/dv/events/pq endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/dv/events/pq
        Required permissions : SDL Data.viewEdr

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Set-SentinelOneDvEventsPq.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1DvEventsPq')]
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

        $ResourceUri = "/web/api/v2.1/dv/events/pq"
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

function Get-SentinelOneDvProcessState {
<#
    .SYNOPSIS
        [DEPRECATED] Get Process State

    .DESCRIPTION
        The Get-SentinelOneDvProcessState cmdlet invokes the GET method of the /web/api/v2.1/dv/process-state endpoint ([DEPRECATED] Get Process State)

        Get details of all Deep Visibility processes from a queryId.To get the ID from "init-query". See "Create Query and get QueryId".

        This endpoint is deprecated by SentinelOne and may be removed in a future API version

    .PARAMETER QueryId
        QueryId obtained when creating a query under Create Query. Example: "q1xx2xx3".

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER SortBy
        Events sorted by field. Example: "SrcProcStartTime".

    .PARAMETER SortOrder
        Event sorting order. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneDvProcessState -QueryId '1234567890'

        Returns the result of the /web/api/v2.1/dv/process-state endpoint

    .EXAMPLE
        Get-SentinelOneDvProcessState -QueryId '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/dv/process-state endpoint limited to the defined number of items

    .EXAMPLE
        Get-SentinelOneDvProcessState -QueryId '1234567890' -AllResults

        Returns every item from the /web/api/v2.1/dv/process-state endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/dv/process-state
        Required permissions : SDL Data.viewEdr

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/DeepVisibility/Get-SentinelOneDvProcessState.html
#>

    [CmdletBinding()]
    [Alias('Get-S1DvProcessState')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$QueryId,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/dv/process-state"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters
        if ($AllResults -and -not $PSBoundParameters.ContainsKey('Limit')) { $UriParameters['limit'] = 1000 }

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

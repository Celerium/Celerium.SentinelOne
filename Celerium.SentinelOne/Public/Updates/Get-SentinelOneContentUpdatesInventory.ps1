function Get-SentinelOneContentUpdatesInventory {
<#
    .SYNOPSIS
        Get Agent Merged Updates

    .DESCRIPTION
        The Get-SentinelOneContentUpdatesInventory cmdlet invokes the GET method of the /web/api/v2.1/content-updates-inventory endpoint (Get Agent Merged Updates)

        Get Agent's merged updates.

    .PARAMETER AgentId
        The ID of the Agent. Example: "225494730938493804".

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'appliedAt', 'agentId', 'assetFamilyType', 'version', 'displayName', 'origin'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneContentUpdatesInventory -AgentId '1234567890'

        Returns the result of the /web/api/v2.1/content-updates-inventory endpoint

    .EXAMPLE
        Get-SentinelOneContentUpdatesInventory -AgentId '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/content-updates-inventory endpoint limited to the defined number of items

    .EXAMPLE
        Get-SentinelOneContentUpdatesInventory -AgentId '1234567890' -AllResults

        Returns every item from the /web/api/v2.1/content-updates-inventory endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/content-updates-inventory
        Required permissions : Endpoints.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Updates/Get-SentinelOneContentUpdatesInventory.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ContentUpdatesInventory')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$AgentId,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [ValidateSet('appliedAt', 'agentId', 'assetFamilyType', 'version', 'displayName', 'origin')]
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

        $ResourceUri = "/web/api/v2.1/content-updates-inventory"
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

function Get-SentinelOneRangerCredGroups {
<#
    .SYNOPSIS
        Get Cred groups

    .DESCRIPTION
        The Get-SentinelOneRangerCredGroups cmdlet invokes the GET method of the /web/api/v2.1/ranger/cred-groups endpoint (Get Cred groups)

        Get the data for each row in the Cred Groups table.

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
        'groupName', 'updatedAt', 'createdAt', 'domain', 'targetOs'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER AccountIds
        Single Account ID to filter by. Example: "225494730938493804".

    .PARAMETER SiteIds
        Single Site ID to filter by. Example: "225494730938493804".

    .PARAMETER GroupName
        Group name being searched

    .PARAMETER GroupNameLike
        Group name being searched

    .PARAMETER Ids
        A list of ids to get

    .PARAMETER TotalDetailsGt
        Get creds with total details greater than the supplied number

    .PARAMETER TargetOs
        The os type for this cred group. Example: "windows".

        Allowed values:
        'windows', 'osx_linux'

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRangerCredGroups

        Returns the result of the /web/api/v2.1/ranger/cred-groups endpoint

    .EXAMPLE
        Get-SentinelOneRangerCredGroups -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/ranger/cred-groups endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneRangerCredGroups -AllResults

        Returns every item from the /web/api/v2.1/ranger/cred-groups endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/ranger/cred-groups
        Required permissions : Ranger.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/NetworkDiscovery/Get-SentinelOneRangerCredGroups.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RangerCredGroups')]
    param (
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
        [ValidateSet('groupName', 'updatedAt', 'createdAt', 'domain', 'targetOs')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$GroupName,

        [Parameter(Mandatory = $false)]
        [string]$GroupNameLike,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [Alias('totalDetails__gt')]
        [int64]$TotalDetailsGt,

        [Parameter(Mandatory = $false)]
        [ValidateSet('windows', 'osx_linux')]
        [string]$TargetOs,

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

        $ResourceUri = "/web/api/v2.1/ranger/cred-groups"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'TotalDetailsGt' = 'totalDetails__gt' }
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

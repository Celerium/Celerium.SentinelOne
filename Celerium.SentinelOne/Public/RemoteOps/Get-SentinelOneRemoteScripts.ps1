function Get-SentinelOneRemoteScripts {
<#
    .SYNOPSIS
        Get Scripts

    .DESCRIPTION
        The Get-SentinelOneRemoteScripts cmdlet invokes the GET method of the /web/api/v2.1/remote-scripts endpoint (Get Scripts)

        Get data of the scripts in the SentinelOne Script Library.
        The SentinelOne Script Library, used for the Remote Script Orchestration feature, gives you a wide range of scripts to collect various forensic artifacts, parse them, and show them in formats that are easy to analyze. Use the scripts to collect information such as hardware and software inventory and configuration, running applications and processes, files and directories, network connections, and more.

    .PARAMETER SkipCount
        If true, total number of items will not be calculated, which speeds up execution time.

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Skip
        Skip first number of items (0-1000). To iterate over more than 1000 items, use "cursor". Example: "150".

    .PARAMETER Limit
        Limit number of returned items (1-1000). Example: "10".

        Default value: 10

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER IsAvailableForArs
        Is the script runnable in Advanced Response Scripts

    .PARAMETER Query
        Query

    .PARAMETER ScriptType
        List of the script types. Example: "artifactCollection".

        Allowed values:
        'artifactCollection', 'dataCollection', 'action'

    .PARAMETER Ids
        A list of script IDs. Example: "225494730938493804,225494730938493915".

    .PARAMETER SortBy
        The column to sort the results by. Example: "id".

        Allowed values:
        'id', 'createdAt', 'mgmtId', 'scopeId', 'scriptName', 'name', 'osTypes', 'createdByUserId', 'inputInstructions', 'inputExample', 'type', 'scriptType', 'version', 'scopeLevel', 'scopePath', 'subscription', 'isAvailableForArs'

    .PARAMETER Cursor
        Cursor position returned by the last request. Use to iterate over more than 1000 items. Example: "YWdlbnRfaWQ6NTgwMjkzODE=".

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER OsTypes
        List of the script OS types. Example: "linux".

        Allowed values:
        'linux', 'macos', 'windows'

    .PARAMETER CountOnly
        If true, only total number of items will be returned, without any of the actual objects.

        Default value: False

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteScripts

        Returns the result of the /web/api/v2.1/remote-scripts endpoint

    .EXAMPLE
        Get-SentinelOneRemoteScripts -AccountIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/remote-scripts endpoint limited to the defined AccountIds scope

    .EXAMPLE
        Get-SentinelOneRemoteScripts -AllResults

        Returns every item from the /web/api/v2.1/remote-scripts endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-scripts
        Required permissions : N/A
        Optional permissions : Remote Script Orchestration.view, Remote Script Orchestration.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteScripts.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteScripts')]
    param (
        [Parameter(Mandatory = $false)]
        [bool]$SkipCount,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [ValidateRange(0, 1000)]
        [int64]$Skip,

        [Parameter(Mandatory = $false)]
        [ValidateRange(1, 1000)]
        [int64]$Limit,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [bool]$IsAvailableForArs,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [ValidateSet('artifactCollection', 'dataCollection', 'action')]
        [string[]]$ScriptType,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [ValidateSet('id', 'createdAt', 'mgmtId', 'scopeId', 'scriptName', 'name', 'osTypes', 'createdByUserId', 'inputInstructions', 'inputExample', 'type', 'scriptType', 'version', 'scopeLevel', 'scopePath', 'subscription', 'isAvailableForArs')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [ValidateSet('linux', 'macos', 'windows')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [bool]$CountOnly,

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

        $ResourceUri = "/web/api/v2.1/remote-scripts"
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

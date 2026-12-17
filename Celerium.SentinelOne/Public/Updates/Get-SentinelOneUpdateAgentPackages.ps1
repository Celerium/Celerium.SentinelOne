function Get-SentinelOneUpdateAgentPackages {
<#
    .SYNOPSIS
        Get Latest Packages

    .DESCRIPTION
        The Get-SentinelOneUpdateAgentPackages cmdlet invokes the GET method of the /web/api/v2.1/update/agent/packages endpoint (Get Latest Packages)

        Get the Agent packages that are uploaded to your Management.
        The response shows the data of each package, including the IDs, which you can use in other commands.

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
        'id', 'createdAt', 'updatedAt', 'osType', 'platformType', 'fileName', 'fileSize', 'fileExtension', 'version', 'status', 'majorVersion', 'minorVersion', 'sha1', 'scopeLevel', 'accessLevel', 'packageType', 'rangerVersion', 'osArch'

    .PARAMETER SortOrder
        Sort direction. Example: "asc".

        Allowed values:
        'asc', 'desc'

    .PARAMETER FileNameContains
        Free-text filter by file name

    .PARAMETER FileSizeContains
        Free-text filter by file size

    .PARAMETER VersionStrContains
        Free-text filter by version string

    .PARAMETER RangerVersionContains
        Free-text filter by Network Scanner version

    .PARAMETER Sha1Contains
        Free-text filter by SHA1 hash

    .PARAMETER SiteNameContains
        Free-text filter by site name

    .PARAMETER AccountNameContains
        Free-text filter by account name

    .PARAMETER SiteIds
        List of Site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER AccountIds
        List of Account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Query
        A free-text search term, will match applicable attributes

    .PARAMETER Ids
        Package ID list. Example: "225494730938493804,225494730938493915".

    .PARAMETER OsTypes
        Os type in. Example: "audit_log_collector_netapp".

        Allowed values:
        'audit_log_collector_netapp', 'windows_legacy', 'macos', 'linux_k8s', 'windows', 'sdk', 'linux', 'threat_detection_s3', 'threat_detection_dell_cava', 'threat_detection_netapp'

    .PARAMETER PlatformType
        Platform type. Example: "audit_log_collector_netapp".

        Allowed values:
        'audit_log_collector_netapp', 'windows_legacy', 'macos', 'linux_k8s', 'windows', 'sdk', 'linux', 'threat_detection_s3', 'threat_detection_dell_cava', 'threat_detection_netapp'

    .PARAMETER PlatformTypes
        Platform type in. Example: "audit_log_collector_netapp".

        Allowed values:
        'audit_log_collector_netapp', 'windows_legacy', 'macos', 'linux_k8s', 'windows', 'sdk', 'linux', 'threat_detection_s3', 'threat_detection_dell_cava', 'threat_detection_netapp'

    .PARAMETER Status
        Status in. Example: "other".

        Allowed values:
        'other', 'ga', 'ea', 'beta'

    .PARAMETER OsArches
        Package OS architecture (32/64 bit), applicable to Windows packages only. Example: "64 bit".

        Allowed values:
        '64 bit', 'ARM64', '32/64 bit', '32 bit/64 bit/ARM64', '32 bit', 'N/A'

    .PARAMETER FileExtension
        File extension. Example: ".msi".

        Allowed values:
        '.msi', '.exe', '.deb', '.rpm', '.bsx', '.pkg', '.img', 'unknown', '.tar', '.zip', '.gz', '.xz'

    .PARAMETER FileExtensions
        File extension. Example: ".msi".

        Allowed values:
        '.msi', '.exe', '.deb', '.rpm', '.bsx', '.pkg', '.img', 'unknown', '.tar', '.zip', '.gz', '.xz'

    .PARAMETER Version
        Agent version. Example: "2.5.1.1320".

    .PARAMETER MajorVersions
        Package major versions

    .PARAMETER MinorVersions
        Package minor versions

    .PARAMETER MinorVersion
        Package minor version

    .PARAMETER Sha1
        Package hash. Example: "2fd4e1c67a2d28fced849ee1bb76e7391b93eb12".

    .PARAMETER RangerVersion
        Network Scanner version. Example: "2.5.1.1320".

    .PARAMETER PackageType
        Package type. Example: "Agent".

        Allowed values:
        'Agent', 'Ranger', 'AgentAndRanger'

    .PARAMETER PackageTypes
        Package type in. Example: "Agent".

        Allowed values:
        'Agent', 'Ranger', 'AgentAndRanger'

    .PARAMETER OsRevision
        Agent os revision

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUpdateAgentPackages

        Returns the result of the /web/api/v2.1/update/agent/packages endpoint

    .EXAMPLE
        Get-SentinelOneUpdateAgentPackages -SiteIds '1234567890' -Limit 10

        Returns the result of the /web/api/v2.1/update/agent/packages endpoint limited to the defined SiteIds scope

    .EXAMPLE
        Get-SentinelOneUpdateAgentPackages -AllResults

        Returns every item from the /web/api/v2.1/update/agent/packages endpoint by following the pagination cursor

    .NOTES
        Endpoint : GET /web/api/v2.1/update/agent/packages
        Required permissions : Packages.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Updates/Get-SentinelOneUpdateAgentPackages.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UpdateAgentPackages')]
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
        [ValidateSet('id', 'createdAt', 'updatedAt', 'osType', 'platformType', 'fileName', 'fileSize', 'fileExtension', 'version', 'status', 'majorVersion', 'minorVersion', 'sha1', 'scopeLevel', 'accessLevel', 'packageType', 'rangerVersion', 'osArch')]
        [string]$SortBy,

        [Parameter(Mandatory = $false)]
        [ValidateSet('asc', 'desc')]
        [string]$SortOrder,

        [Parameter(Mandatory = $false)]
        [Alias('fileName__contains')]
        [string[]]$FileNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('fileSize__contains')]
        [string[]]$FileSizeContains,

        [Parameter(Mandatory = $false)]
        [Alias('versionStr__contains')]
        [string[]]$VersionStrContains,

        [Parameter(Mandatory = $false)]
        [Alias('rangerVersion__contains')]
        [string[]]$RangerVersionContains,

        [Parameter(Mandatory = $false)]
        [Alias('sha1__contains')]
        [string[]]$Sha1Contains,

        [Parameter(Mandatory = $false)]
        [Alias('siteName__contains')]
        [string[]]$SiteNameContains,

        [Parameter(Mandatory = $false)]
        [Alias('accountName__contains')]
        [string[]]$AccountNameContains,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$Query,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [ValidateSet('audit_log_collector_netapp', 'windows_legacy', 'macos', 'linux_k8s', 'windows', 'sdk', 'linux', 'threat_detection_s3', 'threat_detection_dell_cava', 'threat_detection_netapp')]
        [string[]]$OsTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('audit_log_collector_netapp', 'windows_legacy', 'macos', 'linux_k8s', 'windows', 'sdk', 'linux', 'threat_detection_s3', 'threat_detection_dell_cava', 'threat_detection_netapp')]
        [string]$PlatformType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('audit_log_collector_netapp', 'windows_legacy', 'macos', 'linux_k8s', 'windows', 'sdk', 'linux', 'threat_detection_s3', 'threat_detection_dell_cava', 'threat_detection_netapp')]
        [string[]]$PlatformTypes,

        [Parameter(Mandatory = $false)]
        [ValidateSet('other', 'ga', 'ea', 'beta')]
        [string[]]$Status,

        [Parameter(Mandatory = $false)]
        [ValidateSet('64 bit', 'ARM64', '32/64 bit', '32 bit/64 bit/ARM64', '32 bit', 'N/A')]
        [string[]]$OsArches,

        [Parameter(Mandatory = $false)]
        [ValidateSet('.msi', '.exe', '.deb', '.rpm', '.bsx', '.pkg', '.img', 'unknown', '.tar', '.zip', '.gz', '.xz')]
        [string]$FileExtension,

        [Parameter(Mandatory = $false)]
        [ValidateSet('.msi', '.exe', '.deb', '.rpm', '.bsx', '.pkg', '.img', 'unknown', '.tar', '.zip', '.gz', '.xz')]
        [string[]]$FileExtensions,

        [Parameter(Mandatory = $false)]
        [string]$Version,

        [Parameter(Mandatory = $false)]
        [string[]]$MajorVersions,

        [Parameter(Mandatory = $false)]
        [string[]]$MinorVersions,

        [Parameter(Mandatory = $false)]
        [string]$MinorVersion,

        [Parameter(Mandatory = $false)]
        [string]$Sha1,

        [Parameter(Mandatory = $false)]
        [string]$RangerVersion,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Agent', 'Ranger', 'AgentAndRanger')]
        [string]$PackageType,

        [Parameter(Mandatory = $false)]
        [ValidateSet('Agent', 'Ranger', 'AgentAndRanger')]
        [string[]]$PackageTypes,

        [Parameter(Mandatory = $false)]
        [string]$OsRevision,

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

        $ResourceUri = "/web/api/v2.1/update/agent/packages"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -NameMap @{ 'FileNameContains' = 'fileName__contains'; 'FileSizeContains' = 'fileSize__contains'; 'VersionStrContains' = 'versionStr__contains'; 'RangerVersionContains' = 'rangerVersion__contains'; 'Sha1Contains' = 'sha1__contains'; 'SiteNameContains' = 'siteName__contains'; 'AccountNameContains' = 'accountName__contains' }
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

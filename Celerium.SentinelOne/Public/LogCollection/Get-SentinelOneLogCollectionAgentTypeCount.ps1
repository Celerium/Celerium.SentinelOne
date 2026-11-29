function Get-SentinelOneLogCollectionAgentTypeCount {
<#
    .SYNOPSIS
        Get Agent type count

    .DESCRIPTION
        The Get-SentinelOneLogCollectionAgentTypeCount cmdlet invokes the GET method of the /web/api/v2.1/log-collection/agent-type-count endpoint (Get Agent type count)

        Get the total number of log collection rules per agent type

    .PARAMETER AccountIds
        List of account IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER SiteIds
        List of site IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER GroupIds
        List of group IDs to filter by. Example: "225494730938493804,225494730938493915".

    .PARAMETER Tenant
        Indicates a tenant scope request

    .PARAMETER IncludeParents
        Return rules from parent scope levels

        Default value: True

    .PARAMETER IncludeChildren
        Return filters from children scope levels

        Default value: True

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneLogCollectionAgentTypeCount

        Returns the result of the /web/api/v2.1/log-collection/agent-type-count endpoint

    .EXAMPLE
        Get-SentinelOneLogCollectionAgentTypeCount -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/log-collection/agent-type-count endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/log-collection/agent-type-count
        Required permissions : Log Collection Rules.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/LogCollection/Get-SentinelOneLogCollectionAgentTypeCount.html
#>

    [CmdletBinding()]
    [Alias('Get-S1LogCollectionAgentTypeCount')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [bool]$Tenant,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeParents,

        [Parameter(Mandatory = $false)]
        [bool]$IncludeChildren,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/log-collection/agent-type-count"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

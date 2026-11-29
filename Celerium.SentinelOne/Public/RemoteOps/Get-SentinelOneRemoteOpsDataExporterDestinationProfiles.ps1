function Get-SentinelOneRemoteOpsDataExporterDestinationProfiles {
<#
    .SYNOPSIS
        Get available Destination profiles / Get Destination profile by ID

    .DESCRIPTION
        Parameter set [ List ] - The Get-SentinelOneRemoteOpsDataExporterDestinationProfiles cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint (Get available Destination profiles)

        Get Destination profiles available for the specified scope. The profiles are inherited downwards, e.g. the profiles from parent Account and Tenant scopes are available for a Site. At most one of returned destination profiles will be marked as default for the scope. If the scope does not have default profile defined, it's inherited from the higher scope, unless inheritance was broken

        Parameter set [ ById ] - The Get-SentinelOneRemoteOpsDataExporterDestinationProfiles cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id} endpoint (Get Destination profile by ID)

        Get Destination profile with specified ID

    .PARAMETER ScopeLevel
        Scope level to get Destination profile configuration. Example: "tenant".

        Allowed values:
        'tenant', 'account', 'site', 'group'

    .PARAMETER ScopeId
        Scope ID to get Destination profiles configuration. Example: "225494730938493804".

    .PARAMETER ProfileId
        Profile ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteOpsDataExporterDestinationProfiles

        Returns the result of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint

    .EXAMPLE
        Get-SentinelOneRemoteOpsDataExporterDestinationProfiles -ProfileId '1234567890'

        Returns the result of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-ops/data-exporter/destination-profiles
        Endpoint : GET /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id}
        Required permissions : Remote Script Orchestration.viewDestinationCredentials, Remote Script Orchestration.manageDestinationCredentials

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsDataExporterDestinationProfiles.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List')]
    [Alias('Get-S1RemoteOpsDataExporterDestinationProfiles', 'Get-SentinelOneRemoteOpsDataExporterDestinationProfilesById', 'Get-S1RemoteOpsDataExporterDestinationProfilesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('id', 'profile_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ProfileId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [ValidateSet('tenant', 'account', 'site', 'group')]
        [string]$ScopeLevel,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
        [Parameter(Mandatory = $false, ParameterSetName = 'ById')]
        [string]$ScopeId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/web/api/v2.1/remote-ops/data-exporter/destination-profiles/$([System.Uri]::EscapeDataString($ProfileId))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ProfileId'
            }
            default {
                $ResourceUri = "/web/api/v2.1/remote-ops/data-exporter/destination-profiles"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters
            }
        }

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

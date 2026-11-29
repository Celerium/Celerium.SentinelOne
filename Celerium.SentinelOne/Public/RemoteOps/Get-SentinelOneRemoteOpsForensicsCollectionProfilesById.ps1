function Get-SentinelOneRemoteOpsForensicsCollectionProfilesById {
<#
    .SYNOPSIS
        Get Collection profile by ID

    .DESCRIPTION
        The Get-SentinelOneRemoteOpsForensicsCollectionProfilesById cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/forensics/collection-profiles/{profile_id} endpoint (Get Collection profile by ID)

        Get contents of an existing Forensics Collection profile, including specification of artifacts to be collected and profile metadata.

    .PARAMETER ProfileId
        Profile ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteOpsForensicsCollectionProfilesById -ProfileId '1234567890'

        Returns the result of the /web/api/v2.1/remote-ops/forensics/collection-profiles/{profile_id} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-ops/forensics/collection-profiles/{profile_id}
        Required permissions : Remote Ops Forensics.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsCollectionProfilesById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteOpsForensicsCollectionProfilesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'profile_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ProfileId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/remote-ops/forensics/collection-profiles/$([System.Uri]::EscapeDataString($ProfileId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ProfileId'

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

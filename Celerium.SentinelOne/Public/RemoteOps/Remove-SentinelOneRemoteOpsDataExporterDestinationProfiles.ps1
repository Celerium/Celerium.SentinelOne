function Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles {
<#
    .SYNOPSIS
        Delete multiple Destination profiles by ID / Delete Destination profile by ID

    .DESCRIPTION
        Parameter set [ List ] - The Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles cmdlet invokes the DELETE method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint (Delete multiple Destination profiles by ID)

        Delete multiple Destination profiles. The profiles that are not possible to delete (e.g.non-existing or user does not have proper permissions) are skipped. IDs of successfully deleted profiles are returned in response.

        Parameter set [ ById ] - The Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles cmdlet invokes the DELETE method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id} endpoint (Delete Destination profile by ID)

        Delete Destination profile with specified ID. If the profile was used as default for a scope, the last created profile will be marked as default for that scope.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
        - filter (object) - Filter
            Properties: ids

    .PARAMETER ProfileId
        Profile ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles -WhatIf

        Shows the DELETE request to the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint without sending it

    .EXAMPLE
        Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles -ProfileId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/remote-ops/data-exporter/destination-profiles
        Endpoint : DELETE /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id}
        Required permissions : Remote Script Orchestration.manageDestinationCredentials

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Remove-SentinelOneRemoteOpsDataExporterDestinationProfiles.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1RemoteOpsDataExporterDestinationProfiles', 'Remove-SentinelOneRemoteOpsDataExporterDestinationProfilesById', 'Remove-S1RemoteOpsDataExporterDestinationProfilesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('id', 'profile_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ProfileId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/web/api/v2.1/remote-ops/data-exporter/destination-profiles/$([System.Uri]::EscapeDataString($ProfileId))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ProfileId'
            }
            default {
                $ResourceUri = "/web/api/v2.1/remote-ops/data-exporter/destination-profiles"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
        }

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

function Set-SentinelOneRemoteOpsDataExporterDestinationProfilesById {
<#
    .SYNOPSIS
        Update existing Destination profile

    .DESCRIPTION
        The Set-SentinelOneRemoteOpsDataExporterDestinationProfilesById cmdlet invokes the PUT method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id} endpoint (Update existing Destination profile)

        Update contents of existing Destination profile with specified ID. All the profile data should be specified, even if the values are not changed. If the updated profile is requested to be default, the default profile of its scope is modified.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER ProfileId
        Profile ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: apiKey, apiUrl, isDefault, name

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRemoteOpsDataExporterDestinationProfilesById -ProfileId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/remote-ops/data-exporter/destination-profiles/{profile_id}
        Required permissions : Remote Script Orchestration.manageDestinationCredentials

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Set-SentinelOneRemoteOpsDataExporterDestinationProfilesById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RemoteOpsDataExporterDestinationProfilesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'profile_id')]
        [ValidateNotNullOrEmpty()]
        [string]$ProfileId,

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

        $ResourceUri = "/web/api/v2.1/remote-ops/data-exporter/destination-profiles/$([System.Uri]::EscapeDataString($ProfileId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'ProfileId', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

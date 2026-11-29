function Set-SentinelOneRemoteOpsDataExporterDestinationProfiles {
<#
    .SYNOPSIS
        Create new Destination profile

    .DESCRIPTION
        The Set-SentinelOneRemoteOpsDataExporterDestinationProfiles cmdlet invokes the POST method of the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint (Create new Destination profile)

        Create Destination profile inside specified scope. If the created profile is requested to be default, the default profile of the specified scope is overriden.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - apiKey (string) - Write key of api account to upload data
        - apiUrl (string) - URL of api instance to upload the events
        - destination (string) - Destination profile type
        - isDefault (boolean) - Flag if the profile should be marked as default in it's scope
        - name (string) - Destination profile name
        - scopeId (string) - Scope ID to store the Destination profile
        - scopeLevel (string) - Scope level to store the Destination profile

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRemoteOpsDataExporterDestinationProfiles -WhatIf

        Shows the POST request to the /web/api/v2.1/remote-ops/data-exporter/destination-profiles endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/remote-ops/data-exporter/destination-profiles
        Required permissions : Remote Script Orchestration.manageDestinationCredentials

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Set-SentinelOneRemoteOpsDataExporterDestinationProfiles.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RemoteOpsDataExporterDestinationProfiles')]
    param (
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

        $ResourceUri = "/web/api/v2.1/remote-ops/data-exporter/destination-profiles"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

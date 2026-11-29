function Remove-SentinelOneLocations {
<#
    .SYNOPSIS
        Delete Locations

    .DESCRIPTION
        The Remove-SentinelOneLocations cmdlet invokes the DELETE method of the /web/api/v2.1/locations endpoint (Delete Locations)

        Delete location definitions of a given location. To get location IDs, run "locations".

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: ids

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneLocations -WhatIf

        Shows the DELETE request to the /web/api/v2.1/locations endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/locations
        Required permissions : Locations.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Locations/Remove-SentinelOneLocations.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1Locations')]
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

        $ResourceUri = "/web/api/v2.1/locations"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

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

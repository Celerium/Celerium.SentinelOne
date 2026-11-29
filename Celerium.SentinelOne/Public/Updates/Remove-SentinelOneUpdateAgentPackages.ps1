function Remove-SentinelOneUpdateAgentPackages {
<#
    .SYNOPSIS
        Delete Packages

    .DESCRIPTION
        The Remove-SentinelOneUpdateAgentPackages cmdlet invokes the DELETE method of the /web/api/v2.1/update/agent/packages endpoint (Delete Packages)

        Delete Agent packages from your Management. Use the IDs from Get Latest Packages.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: ids

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneUpdateAgentPackages -WhatIf

        Shows the DELETE request to the /web/api/v2.1/update/agent/packages endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/update/agent/packages
        Required permissions : Packages.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Updates/Remove-SentinelOneUpdateAgentPackages.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1UpdateAgentPackages')]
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

        $ResourceUri = "/web/api/v2.1/update/agent/packages"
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

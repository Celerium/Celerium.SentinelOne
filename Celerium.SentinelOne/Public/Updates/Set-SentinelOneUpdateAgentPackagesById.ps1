function Set-SentinelOneUpdateAgentPackagesById {
<#
    .SYNOPSIS
        Update package

    .DESCRIPTION
        The Set-SentinelOneUpdateAgentPackagesById cmdlet invokes the PUT method of the /web/api/v2.1/update/agent/packages/{package_id} endpoint (Update package)

        Update the metadata for an existing package.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER PackageId
        Package ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: accountIds, minorVersion, osArch, rangerVersion, scopeLevel, siteIds, status, supportedOsVersions, version

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUpdateAgentPackagesById -PackageId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/update/agent/packages/{package_id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/update/agent/packages/{package_id}
        Required permissions : Packages.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Updates/Set-SentinelOneUpdateAgentPackagesById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UpdateAgentPackagesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'package_id')]
        [ValidateNotNullOrEmpty()]
        [string]$PackageId,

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

        $ResourceUri = "/web/api/v2.1/update/agent/packages/$([System.Uri]::EscapeDataString($PackageId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'PackageId', 'Data'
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

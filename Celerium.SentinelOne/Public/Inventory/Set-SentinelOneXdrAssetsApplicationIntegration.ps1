function Set-SentinelOneXdrAssetsApplicationIntegration {
<#
    .SYNOPSIS
        Assets using POST

    .DESCRIPTION
        The Set-SentinelOneXdrAssetsApplicationIntegration cmdlet invokes the POST method of the /web/api/v2.1/xdr/assets/application-integration endpoint (Assets using POST)

        POST API to get Assets

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object)
        - filter (object)
            Properties: accountIds, activeCoverage, activeCoverage__nin, alertSeverity, allTagsKey, allTagsKeyValue, allTagsKeyValue__nin, allTagsKey__exists, allTagsKey__nexists, allTagsKey__nin, assetContactEmail, assetContactEmail__nin, assetCriticality, assetCriticality__nin, assetEnvironment, assetEnvironment__nin, assetStatus, assetStatus__nin, cloudProviderAccountId, cloudProviderAccountId__contains, cloudProviderAccountId__nin, cloudProviderAccountName, cloudProviderAccountName__contains, cloudProviderAccountName__nin, cloudProviderOrganizationUnit__contains, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrAssetsApplicationIntegration -WhatIf

        Shows the POST request to the /web/api/v2.1/xdr/assets/application-integration endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/xdr/assets/application-integration
        Required permissions : XDR Inventory.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Inventory/Set-SentinelOneXdrAssetsApplicationIntegration.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrAssetsApplicationIntegration')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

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

        $ResourceUri = "/web/api/v2.1/xdr/assets/application-integration"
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

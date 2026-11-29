function Set-SentinelOneSingularityMarketplaceApplicationsPost {
<#
    .SYNOPSIS
        Install Applications

    .DESCRIPTION
        The Set-SentinelOneSingularityMarketplaceApplicationsPost cmdlet invokes the POST method of the /web/api/v2.1/singularity-marketplace/applications endpoint (Install Applications)

        Install application from the Application Catalog.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object)
            Properties: applicationInstanceName, configurations
        - filter (object)
            Properties: accountIds, applicationCatalogId, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSingularityMarketplaceApplicationsPost -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/singularity-marketplace/applications endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/singularity-marketplace/applications
        Required permissions : Singularity Marketplace.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Set-SentinelOneSingularityMarketplaceApplicationsPost.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SingularityMarketplaceApplicationsPost')]
    param (
        [Parameter(Mandatory = $true)]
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

        $ResourceUri = "/web/api/v2.1/singularity-marketplace/applications"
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

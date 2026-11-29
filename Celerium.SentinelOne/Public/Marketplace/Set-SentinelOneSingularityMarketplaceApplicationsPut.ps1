function Set-SentinelOneSingularityMarketplaceApplicationsPut {
<#
    .SYNOPSIS
        Update Application Configuration

    .DESCRIPTION
        The Set-SentinelOneSingularityMarketplaceApplicationsPut cmdlet invokes the PUT method of the /web/api/v2.1/singularity-marketplace/applications endpoint (Update Application Configuration)

        Update installed application configuration.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object)
            Properties: applicationIdToNameMap, configurations
        - filter (object)
            Properties: accountIds, groupIds, ids, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSingularityMarketplaceApplicationsPut -Data @{ data = @{} } -WhatIf

        Shows the PUT request to the /web/api/v2.1/singularity-marketplace/applications endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/singularity-marketplace/applications
        Required permissions : Singularity Marketplace.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Set-SentinelOneSingularityMarketplaceApplicationsPut.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SingularityMarketplaceApplicationsPut')]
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

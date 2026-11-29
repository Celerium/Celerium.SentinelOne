function Remove-SentinelOneSingularityMarketplaceApplications {
<#
    .SYNOPSIS
        Delete Application

    .DESCRIPTION
        The Remove-SentinelOneSingularityMarketplaceApplications cmdlet invokes the DELETE method of the /web/api/v2.1/singularity-marketplace/applications endpoint (Delete Application)

        Delete application integration from your Marketplace.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object)
            Properties: accountIds, application_catalog_id, creator__contains, groupIds, id, name__contains, query, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneSingularityMarketplaceApplications -Data @{ data = @{} } -WhatIf

        Shows the DELETE request to the /web/api/v2.1/singularity-marketplace/applications endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/singularity-marketplace/applications
        Required permissions : Singularity Marketplace.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Marketplace/Remove-SentinelOneSingularityMarketplaceApplications.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1SingularityMarketplaceApplications')]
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

function Set-SentinelOneLicensesUpdateSitesModules {
<#
    .SYNOPSIS
        Update sites add-ons

    .DESCRIPTION
        The Set-SentinelOneLicensesUpdateSitesModules cmdlet invokes the PUT method of the /web/api/v2.1/licenses/update-sites-modules endpoint (Update sites add-ons)

        Change the add-ons of the sites by a given filter

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: modules, operation
        - filter (object) - Filter
            Properties: accountId, accountIds, accountName__contains, activeLicenses, adminOnly, availableMoveSites, createdAt, description, description__contains, expiration, externalId, features, healthStatus, isDefault, module, name, name__contains, query, registrationToken, siteIds, siteType, sku, state, states, statesNin, ...

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneLicensesUpdateSitesModules -WhatIf

        Shows the PUT request to the /web/api/v2.1/licenses/update-sites-modules endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/licenses/update-sites-modules
        Required permissions : Sites.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Licenses/Set-SentinelOneLicensesUpdateSitesModules.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1LicensesUpdateSitesModules')]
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

        $ResourceUri = "/web/api/v2.1/licenses/update-sites-modules"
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

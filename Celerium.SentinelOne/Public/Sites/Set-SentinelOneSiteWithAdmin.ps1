function Set-SentinelOneSiteWithAdmin {
<#
    .SYNOPSIS
        Create Site and User

    .DESCRIPTION
        The Set-SentinelOneSiteWithAdmin cmdlet invokes the POST method of the /web/api/v2.1/site-with-admin endpoint (Create Site and User)

        Create a Site and an Admin role user. This requires an Admin role with a Global scope or Account scope that has permissions over the Account to which the Site will belong.
        You must have a license for a new Site.
        In the body of this request, include the policy and user properties.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: accountId, accountSfId, description, expiration, externalId, inheritAccountExpiration, inherits, irFields, licenses, name, policy, promptFields, siteType, sku, suite, totalLicenses, unlimitedExpiration, unlimitedLicenses, usageType, user

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSiteWithAdmin -WhatIf

        Shows the POST request to the /web/api/v2.1/site-with-admin endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/site-with-admin
        Required permissions : Sites.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Sites/Set-SentinelOneSiteWithAdmin.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SiteWithAdmin')]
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

        $ResourceUri = "/web/api/v2.1/site-with-admin"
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

function Set-SentinelOneIdentityAdserviceDeleteAdConfiguration {
<#
    .SYNOPSIS
        Delete AD configuration

    .DESCRIPTION
        The Set-SentinelOneIdentityAdserviceDeleteAdConfiguration cmdlet invokes the POST method of the /web/api/v2.1/identity/adservice/api/deleteAdConfiguration endpoint (Delete AD configuration)

        Delete one or more AD configurations

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Enter exactly one scope based on the user's scope level: use accountIds for account-scoped users, siteIds for site-scoped users, or groupIds for group-scoped...
            Properties: accountIds, groupIds, siteIds
        - input (array)

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneIdentityAdserviceDeleteAdConfiguration -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/identity/adservice/api/deleteAdConfiguration endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/identity/adservice/api/deleteAdConfiguration
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Set-SentinelOneIdentityAdserviceDeleteAdConfiguration.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1IdentityAdserviceDeleteAdConfiguration')]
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

        $ResourceUri = "/web/api/v2.1/identity/adservice/api/deleteAdConfiguration"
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

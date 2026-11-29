function Set-SentinelOneIdentityAdserviceIsIDREnabledOnEndpoint {
<#
    .SYNOPSIS
        Check if IDR is enabled on endpoint

    .DESCRIPTION
        The Set-SentinelOneIdentityAdserviceIsIDREnabledOnEndpoint cmdlet invokes the POST method of the /web/api/v2.1/identity/adservice/api/isIDREnabledOnEndpoint endpoint (Check if IDR is enabled on endpoint)

        Check if Incident Detection and Response is enabled on the specified endpoint

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Enter exactly one scope based on the user's scope level: use accountIds for account-scoped users, siteIds for site-scoped users, or groupIds for group-scoped...
            Properties: accountIds, groupIds, siteIds
        - input (object)
            Properties: agentUuid, requestId

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneIdentityAdserviceIsIDREnabledOnEndpoint -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/identity/adservice/api/isIDREnabledOnEndpoint endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/identity/adservice/api/isIDREnabledOnEndpoint
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Set-SentinelOneIdentityAdserviceIsIDREnabledOnEndpoint.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1IdentityAdserviceIsIDREnabledOnEndpoint')]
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

        $ResourceUri = "/web/api/v2.1/identity/adservice/api/isIDREnabledOnEndpoint"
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

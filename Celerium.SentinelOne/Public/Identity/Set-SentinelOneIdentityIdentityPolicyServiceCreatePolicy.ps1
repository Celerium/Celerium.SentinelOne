function Set-SentinelOneIdentityIdentityPolicyServiceCreatePolicy {
<#
    .SYNOPSIS
        Create Policy

    .DESCRIPTION
        The Set-SentinelOneIdentityIdentityPolicyServiceCreatePolicy cmdlet invokes the POST method of the /web/api/v2.1/identity/identity-policy-service/api/createPolicy endpoint (Create Policy)

        Creates a new identity policy for the current scope.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Enter exactly one scope based on the user's scope level: use accountIds for account-scoped users, siteIds for site-scoped users, or groupIds for group-scoped...
            Properties: accountIds, groupIds, siteIds
        - input (object) - Policy create/update input.
            Properties: createdBy, createdTimestamp, deployedOnServer, description, ednInstanceId, engineConfigurationInput, lastModifiedBy, lastModifiedTimestamp, loggedInUser, mgmtId, name, policyId, policyStatus, policyType, rootDomainList, scopeId, scopeLevel, tenantId

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneIdentityIdentityPolicyServiceCreatePolicy -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/identity/identity-policy-service/api/createPolicy endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/identity/identity-policy-service/api/createPolicy
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Set-SentinelOneIdentityIdentityPolicyServiceCreatePolicy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1IdentityIdentityPolicyServiceCreatePolicy')]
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

        $ResourceUri = "/web/api/v2.1/identity/identity-policy-service/api/createPolicy"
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

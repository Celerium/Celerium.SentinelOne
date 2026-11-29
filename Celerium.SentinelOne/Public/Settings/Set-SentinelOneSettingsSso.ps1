function Set-SentinelOneSettingsSso {
<#
    .SYNOPSIS
        Set SSO Settings

    .DESCRIPTION
        The Set-SentinelOneSettingsSso cmdlet invokes the PUT method of the /web/api/v2.1/settings/sso endpoint (Set SSO Settings)

        Change the Single Sign-On configuration for the given Sites (to get the IDs, run "sites") or Accounts ("accounts").
        The Management supports SAML 2.0 and will integrate with SAML 2.0 compliant SSO providers.
        SentinelOne Technical Support can help you with issues related to the provider we tested: Okta. To use a different ID provider, see the provider documentation and support.
        For requirements and best practices of Okta integration, see https://support.sentinelone.com/hc/en-us/articles/360004195714.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: autoProvisioning, defaultUserRole, defaultUserRoleId, domains, enabled, idpCertContent, idpCertName, idpEntityId, idpSsoUrl, signRequest, ssoElevatedSessionReauthType, ssoInheritDomainsFrom, ssoPropagateDomainsToChildren
        - filter (object) - Filter
            Properties: accountIds, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSettingsSso -WhatIf

        Shows the PUT request to the /web/api/v2.1/settings/sso endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/settings/sso
        Required permissions : Integrations.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Set-SentinelOneSettingsSso.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SettingsSso')]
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

        $ResourceUri = "/web/api/v2.1/settings/sso"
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

function Set-SentinelOneSystemConfiguration {
<#
    .SYNOPSIS
        Set System Config

    .DESCRIPTION
        The Set-SentinelOneSystemConfiguration cmdlet invokes the PUT method of the /web/api/v2.1/system/configuration endpoint (Set System Config)

        Change the system configuration.
        Before you run this, see Get System Config.
        This command requires a Global Admin user or Support.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: accessibleUrl, advancedMode, allowDuplicateSite, allowedDomains, cloudIntelligenceOn, cloudLastConnectionTime, earlyAccess, earlyAccessPlatforms, globalTwoFaEnabled, passwordExpiration, rememberMeLength, tfaEnrollmentExpiration, uiInactivityTimeoutSeconds
        - filter (object) - Filter section determines the configuration scope. Provide a site ID or leave empty for global configuration.
            Properties: accountIds, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSystemConfiguration -WhatIf

        Shows the PUT request to the /web/api/v2.1/system/configuration endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/system/configuration
        Required permissions : Configuration.edit
        Optional permissions : Users.allow2FAForOtherUsers

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/System/Set-SentinelOneSystemConfiguration.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SystemConfiguration')]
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

        $ResourceUri = "/web/api/v2.1/system/configuration"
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

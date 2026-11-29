function Set-SentinelOneSettingsMicrosoft {
<#
    .SYNOPSIS
        Set Microsoft Settings

    .DESCRIPTION
        The Set-SentinelOneSettingsMicrosoft cmdlet invokes the PUT method of the /web/api/v2.1/settings/microsoft endpoint (Set Microsoft Settings)

        [DEPRECATED] Update Microsoft settings for the given Sites or Accounts.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: enabled, expiryDate, inherits, url
        - filter (object) - Filter
            Properties: accountIds, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSettingsMicrosoft -WhatIf

        Shows the PUT request to the /web/api/v2.1/settings/microsoft endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/settings/microsoft
        Required permissions : Integrations.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Set-SentinelOneSettingsMicrosoft.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SettingsMicrosoft')]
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

        $ResourceUri = "/web/api/v2.1/settings/microsoft"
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

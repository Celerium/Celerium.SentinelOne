function Set-SentinelOneSettingsActiveDirectoryTest {
<#
    .SYNOPSIS
        Test AD Settings

    .DESCRIPTION
        The Set-SentinelOneSettingsActiveDirectoryTest cmdlet invokes the POST method of the /web/api/v2.1/settings/active-directory/test endpoint (Test AD Settings)

        Test Active Directory settings.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: enabled, host, password, port, rootDn, ssl, username

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSettingsActiveDirectoryTest -WhatIf

        Shows the POST request to the /web/api/v2.1/settings/active-directory/test endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/settings/active-directory/test
        Required permissions : Integrations.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Settings/Set-SentinelOneSettingsActiveDirectoryTest.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SettingsActiveDirectoryTest')]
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

        $ResourceUri = "/web/api/v2.1/settings/active-directory/test"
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

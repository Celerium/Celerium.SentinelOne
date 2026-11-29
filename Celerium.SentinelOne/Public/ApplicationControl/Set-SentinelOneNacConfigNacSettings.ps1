function Set-SentinelOneNacConfigNacSettings {
<#
    .SYNOPSIS
        Update NAC settings

    .DESCRIPTION
        The Set-SentinelOneNacConfigNacSettings cmdlet invokes the PUT method of the /web/api/v2.1/nac/config/api/v1/nac/settings endpoint (Update NAC settings)

        Updates or creates NAC Application Control settings for the given scope

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - enableApplicationControl (boolean) - Whether NAC is enabled
        - fallbackBehavior (string) - Default behavior
        - inheritApplicationControl (boolean) - Whether settings are inherited
        - scope (object) - Scope selector as JSON
            Properties: scopeIds, scopeType

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneNacConfigNacSettings -Data @{ data = @{} } -WhatIf

        Shows the PUT request to the /web/api/v2.1/nac/config/api/v1/nac/settings endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/nac/config/api/v1/nac/settings
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Set-SentinelOneNacConfigNacSettings.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1NacConfigNacSettings')]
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

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/settings"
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

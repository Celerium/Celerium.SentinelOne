function Set-SentinelOneNacConfigNacRules {
<#
    .SYNOPSIS
        Create or update NAC rule

    .DESCRIPTION
        The Set-SentinelOneNacConfigNacRules cmdlet invokes the POST method of the /web/api/v2.1/nac/config/api/v1/nac/rules endpoint (Create or update NAC rule)

        Creates a new NAC rule if id is absent, otherwise updates the existing rule

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - behavior (string) - Rule behavior
        - description (string) - Description
        - exceptions (array) - Exceptions
        - id (string) - Rule ID
        - osType (array) - OS types
        - parameters (object) - Rule conditions input
            Properties: parentProcess, path, process, publisher, sha256, signer
        - propagation (boolean) - Whether propagation is enabled
        - ruleName (string) - Rule name
        - scope (object) - Scope selector as JSON
            Properties: scopeIds, scopeType

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneNacConfigNacRules -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/nac/config/api/v1/nac/rules endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/nac/config/api/v1/nac/rules
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Set-SentinelOneNacConfigNacRules.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1NacConfigNacRules')]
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

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/rules"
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

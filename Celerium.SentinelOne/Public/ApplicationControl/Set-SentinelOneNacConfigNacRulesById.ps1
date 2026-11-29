function Set-SentinelOneNacConfigNacRulesById {
<#
    .SYNOPSIS
        Update NAC rule

    .DESCRIPTION
        The Set-SentinelOneNacConfigNacRulesById cmdlet invokes the PUT method of the /web/api/v2.1/nac/config/api/v1/nac/rules/{id} endpoint (Update NAC rule)

        Updates an existing Native Application Control rule by ID

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Defines the id value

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
        Set-SentinelOneNacConfigNacRulesById -Id '1234567890' -Data @{ data = @{} } -WhatIf

        Shows the PUT request to the /web/api/v2.1/nac/config/api/v1/nac/rules/{id} endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/nac/config/api/v1/nac/rules/{id}
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Set-SentinelOneNacConfigNacRulesById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1NacConfigNacRulesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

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

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/rules/$([System.Uri]::EscapeDataString($Id))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'Data'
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

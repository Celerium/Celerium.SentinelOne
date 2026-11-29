function Get-SentinelOneNacConfigNacRulesById {
<#
    .SYNOPSIS
        Get a single NAC rule

    .DESCRIPTION
        The Get-SentinelOneNacConfigNacRulesById cmdlet invokes the GET method of the /web/api/v2.1/nac/config/api/v1/nac/rules/{id} endpoint (Get a single NAC rule)

        Retrieves a single NAC rule by its ID

    .PARAMETER Id
        Defines the id value

    .PARAMETER ScopeType
        Scope Type

    .PARAMETER ScopeId
        Scope ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneNacConfigNacRulesById -Id '1234567890'

        Returns the result of the /web/api/v2.1/nac/config/api/v1/nac/rules/{id} endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/nac/config/api/v1/nac/rules/{id}
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Get-SentinelOneNacConfigNacRulesById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1NacConfigNacRulesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [string]$ScopeType,

        [Parameter(Mandatory = $false)]
        [string]$ScopeId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/rules/$([System.Uri]::EscapeDataString($Id))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

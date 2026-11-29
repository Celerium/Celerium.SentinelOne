function Get-SentinelOneNacConfigNacRulesChangelog {
<#
    .SYNOPSIS
        Get rule change log

    .DESCRIPTION
        The Get-SentinelOneNacConfigNacRulesChangelog cmdlet invokes the GET method of the /web/api/v2.1/nac/config/api/v1/nac/rules/{id}/changelog endpoint (Get rule change log)

        Retrieves the change history for a specific rule

    .PARAMETER Id
        Defines the id value

    .PARAMETER ScopeType
        Scope Type

    .PARAMETER ScopeId
        Scope ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneNacConfigNacRulesChangelog -Id '1234567890'

        Returns the result of the /web/api/v2.1/nac/config/api/v1/nac/rules/{id}/changelog endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/nac/config/api/v1/nac/rules/{id}/changelog
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Get-SentinelOneNacConfigNacRulesChangelog.html
#>

    [CmdletBinding()]
    [Alias('Get-S1NacConfigNacRulesChangelog')]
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

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/rules/$([System.Uri]::EscapeDataString($Id))/changelog"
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

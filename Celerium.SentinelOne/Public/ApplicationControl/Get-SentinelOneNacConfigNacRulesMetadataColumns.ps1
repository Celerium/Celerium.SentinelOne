function Get-SentinelOneNacConfigNacRulesMetadataColumns {
<#
    .SYNOPSIS
        Get column metadata

    .DESCRIPTION
        The Get-SentinelOneNacConfigNacRulesMetadataColumns cmdlet invokes the GET method of the /web/api/v2.1/nac/config/api/v1/nac/rules/metadata/columns endpoint (Get column metadata)

        Retrieves metadata about rule table columns

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneNacConfigNacRulesMetadataColumns

        Returns the result of the /web/api/v2.1/nac/config/api/v1/nac/rules/metadata/columns endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/nac/config/api/v1/nac/rules/metadata/columns
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Get-SentinelOneNacConfigNacRulesMetadataColumns.html
#>

    [CmdletBinding()]
    [Alias('Get-S1NacConfigNacRulesMetadataColumns')]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/rules/metadata/columns"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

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

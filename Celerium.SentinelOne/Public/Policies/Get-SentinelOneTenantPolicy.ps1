function Get-SentinelOneTenantPolicy {
<#
    .SYNOPSIS
        Global Policy

    .DESCRIPTION
        The Get-SentinelOneTenantPolicy cmdlet invokes the GET method of the /web/api/v2.1/tenant/policy endpoint (Global Policy)

        Get the Global policy. This is the default policy for your deployment. See also: Get Policy.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneTenantPolicy

        Returns the result of the /web/api/v2.1/tenant/policy endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/tenant/policy
        Required permissions : Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Policies/Get-SentinelOneTenantPolicy.html
#>

    [CmdletBinding()]
    [Alias('Get-S1TenantPolicy')]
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

        $ResourceUri = "/web/api/v2.1/tenant/policy"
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

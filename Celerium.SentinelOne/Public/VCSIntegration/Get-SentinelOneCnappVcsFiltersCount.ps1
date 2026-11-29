function Get-SentinelOneCnappVcsFiltersCount {
<#
    .SYNOPSIS
        Fetch filter count

    .DESCRIPTION
        The Get-SentinelOneCnappVcsFiltersCount cmdlet invokes the GET method of the /web/api/v2.1/cnapp/vcs/filters/count endpoint (Fetch filter count)

        Fetch filter count

    .PARAMETER ScopeType
        Defines the scopeType value

    .PARAMETER ScopeIds
        Defines the scopeIds value

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCnappVcsFiltersCount -ScopeType 'Example' -ScopeIds '1234567890'

        Returns the result of the /web/api/v2.1/cnapp/vcs/filters/count endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/cnapp/vcs/filters/count
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/VCSIntegration/Get-SentinelOneCnappVcsFiltersCount.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CnappVcsFiltersCount')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeType,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$ScopeIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/cnapp/vcs/filters/count"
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

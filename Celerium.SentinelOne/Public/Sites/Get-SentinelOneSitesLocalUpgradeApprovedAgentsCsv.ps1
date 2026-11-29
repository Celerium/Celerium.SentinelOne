function Get-SentinelOneSitesLocalUpgradeApprovedAgentsCsv {
<#
    .SYNOPSIS
        Get a CSV file of local upgrade/downgrade Site authorization data

    .DESCRIPTION
        The Get-SentinelOneSitesLocalUpgradeApprovedAgentsCsv cmdlet invokes the GET method of the /web/api/v2.1/sites/{site_id}/local-upgrade-approved-agents-csv endpoint (Get a CSV file of local upgrade/downgrade Site authorization data)

        Get a CSV file containing the Agents authorized for local upgrades/downgrades, in this Site.

    .PARAMETER SiteId
        Site ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSitesLocalUpgradeApprovedAgentsCsv -SiteId '1234567890'

        Returns the result of the /web/api/v2.1/sites/{site_id}/local-upgrade-approved-agents-csv endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/sites/{site_id}/local-upgrade-approved-agents-csv
        Required permissions : Local Upgrade/Downgrade Authorization.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Sites/Get-SentinelOneSitesLocalUpgradeApprovedAgentsCsv.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SitesLocalUpgradeApprovedAgentsCsv')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'site_id')]
        [ValidateNotNullOrEmpty()]
        [string]$SiteId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/sites/$([System.Uri]::EscapeDataString($SiteId))/local-upgrade-approved-agents-csv"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'SiteId'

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

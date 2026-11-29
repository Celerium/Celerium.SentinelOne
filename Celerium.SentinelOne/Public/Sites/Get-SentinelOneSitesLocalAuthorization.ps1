function Get-SentinelOneSitesLocalAuthorization {
<#
    .SYNOPSIS
        Get local upgrade/downgrade Site authorization

    .DESCRIPTION
        The Get-SentinelOneSitesLocalAuthorization cmdlet invokes the GET method of the /web/api/v2.1/sites/{site_id}/local-authorization endpoint (Get local upgrade/downgrade Site authorization)

        Get the time when authorization of local upgrades/downgrades expires, and the number of Agents authorized for local upgrades/downgrades, in this Site.

    .PARAMETER SiteId
        Site ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSitesLocalAuthorization -SiteId '1234567890'

        Returns the result of the /web/api/v2.1/sites/{site_id}/local-authorization endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/sites/{site_id}/local-authorization
        Required permissions : Local Upgrade/Downgrade Authorization.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Sites/Get-SentinelOneSitesLocalAuthorization.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SitesLocalAuthorization')]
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

        $ResourceUri = "/web/api/v2.1/sites/$([System.Uri]::EscapeDataString($SiteId))/local-authorization"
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

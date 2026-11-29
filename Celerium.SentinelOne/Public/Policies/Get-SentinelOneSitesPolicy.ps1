function Get-SentinelOneSitesPolicy {
<#
    .SYNOPSIS
        Site Policy

    .DESCRIPTION
        The Get-SentinelOneSitesPolicy cmdlet invokes the GET method of the /web/api/v2.1/sites/{site_id}/policy endpoint (Site Policy)

        Get the policy of the Site given by ID. To get the ID of a Site, run "sites". See also: Get Policy.

    .PARAMETER SiteId
        Site ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSitesPolicy -SiteId '1234567890'

        Returns the result of the /web/api/v2.1/sites/{site_id}/policy endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/sites/{site_id}/policy
        Required permissions : Policy.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Policies/Get-SentinelOneSitesPolicy.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SitesPolicy')]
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

        $ResourceUri = "/web/api/v2.1/sites/$([System.Uri]::EscapeDataString($SiteId))/policy"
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

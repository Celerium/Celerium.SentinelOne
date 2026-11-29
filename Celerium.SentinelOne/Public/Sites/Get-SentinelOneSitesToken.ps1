function Get-SentinelOneSitesToken {
<#
    .SYNOPSIS
        Get Site registration token by ID

    .DESCRIPTION
        The Get-SentinelOneSitesToken cmdlet invokes the GET method of the /web/api/v2.1/sites/{site_id}/token endpoint (Get Site registration token by ID)

        Get the registration token of the Site of the ID.

    .PARAMETER SiteId
        Site ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSitesToken -SiteId '1234567890'

        Returns the result of the /web/api/v2.1/sites/{site_id}/token endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/sites/{site_id}/token
        Required permissions : Sites.view

        This endpoint can return sensitive data such as secrets, tokens, or credentials. Protect the output accordingly

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Sites/Get-SentinelOneSitesToken.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SitesToken')]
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

        $ResourceUri = "/web/api/v2.1/sites/$([System.Uri]::EscapeDataString($SiteId))/token"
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

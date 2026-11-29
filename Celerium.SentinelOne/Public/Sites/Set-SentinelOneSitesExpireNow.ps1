function Set-SentinelOneSitesExpireNow {
<#
    .SYNOPSIS
        Expire Site

    .DESCRIPTION
        The Set-SentinelOneSitesExpireNow cmdlet invokes the POST method of the /web/api/v2.1/sites/{site_id}/expire-now endpoint (Expire Site)

        Expire the Site of the given ID (run "sites" to get the ID).
        You must have an Admin role with scope access that includes this Site.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER SiteId
        Site ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSitesExpireNow -SiteId '1234567890' -WhatIf

        Shows the POST request to the /web/api/v2.1/sites/{site_id}/expire-now endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/sites/{site_id}/expire-now
        Required permissions : Sites.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Sites/Set-SentinelOneSitesExpireNow.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SitesExpireNow')]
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

        $ResourceUri = "/web/api/v2.1/sites/$([System.Uri]::EscapeDataString($SiteId))/expire-now"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'SiteId'

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

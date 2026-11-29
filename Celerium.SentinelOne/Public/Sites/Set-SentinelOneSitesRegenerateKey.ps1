function Set-SentinelOneSitesRegenerateKey {
<#
    .SYNOPSIS
        Regenerate Site Key

    .DESCRIPTION
        The Set-SentinelOneSitesRegenerateKey cmdlet invokes the PUT method of the /web/api/v2.1/sites/{site_id}/regenerate-key endpoint (Regenerate Site Key)

        Regenerate the key for the given Site.
        To get the site_id, use "sites".

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER SiteId
        Site ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSitesRegenerateKey -SiteId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/sites/{site_id}/regenerate-key endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/sites/{site_id}/regenerate-key
        Required permissions : Sites.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Sites/Set-SentinelOneSitesRegenerateKey.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SitesRegenerateKey')]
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

        $ResourceUri = "/web/api/v2.1/sites/$([System.Uri]::EscapeDataString($SiteId))/regenerate-key"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'SiteId'

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

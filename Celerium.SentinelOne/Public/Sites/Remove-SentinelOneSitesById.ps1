function Remove-SentinelOneSitesById {
<#
    .SYNOPSIS
        Delete Site

    .DESCRIPTION
        The Remove-SentinelOneSitesById cmdlet invokes the DELETE method of the /web/api/v2.1/sites/{site_id} endpoint (Delete Site)

        Delete the Site of the given ID. To get the ID, run "sites".
        You must have an Admin role with scope access that includes the Site.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER SiteId
        Site ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneSitesById -SiteId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/sites/{site_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/sites/{site_id}
        Required permissions : Sites.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Sites/Remove-SentinelOneSitesById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1SitesById')]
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

        $ResourceUri = "/web/api/v2.1/sites/$([System.Uri]::EscapeDataString($SiteId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'SiteId'

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

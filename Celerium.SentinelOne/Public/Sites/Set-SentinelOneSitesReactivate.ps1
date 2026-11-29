function Set-SentinelOneSitesReactivate {
<#
    .SYNOPSIS
        Reactivate Site

    .DESCRIPTION
        The Set-SentinelOneSitesReactivate cmdlet invokes the PUT method of the /web/api/v2.1/sites/{site_id}/reactivate endpoint (Reactivate Site)

        Reactivate an expired Site.
        You must have an Admin role with scope access that includes this Site, and you must have a license for the Site.
        To get the site_id, run "sites".

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER SiteId
        Site ID. Example: "225494730938493804".

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: expiration, unlimited

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSitesReactivate -SiteId '1234567890' -WhatIf

        Shows the PUT request to the /web/api/v2.1/sites/{site_id}/reactivate endpoint without sending it

    .NOTES
        Endpoint : PUT /web/api/v2.1/sites/{site_id}/reactivate
        Required permissions : Sites.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Sites/Set-SentinelOneSitesReactivate.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SitesReactivate')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('id', 'site_id')]
        [ValidateNotNullOrEmpty()]
        [string]$SiteId,

        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/sites/$([System.Uri]::EscapeDataString($SiteId))/reactivate"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'SiteId', 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

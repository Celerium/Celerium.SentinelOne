function Remove-SentinelOneXdrAssetsTagsRules {
<#
    .SYNOPSIS
        Delete tag rules

    .DESCRIPTION
        The Remove-SentinelOneXdrAssetsTagsRules cmdlet invokes the DELETE method of the /web/api/v2.1/xdr/assets/tags/rules endpoint (Delete tag rules)

        Delete tag rules

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER Ids
        The list of tag rule ID identifiers to be removed.

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneXdrAssetsTagsRules -WhatIf

        Shows the DELETE request to the /web/api/v2.1/xdr/assets/tags/rules endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/xdr/assets/tags/rules
        Required permissions : XDR Inventory.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Tags/Remove-SentinelOneXdrAssetsTagsRules.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1XdrAssetsTagsRules')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/xdr/assets/tags/rules"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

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

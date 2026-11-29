function Set-SentinelOneXdrAssetsTagsRulesPost {
<#
    .SYNOPSIS
        Create new tag rule

    .DESCRIPTION
        The Set-SentinelOneXdrAssetsTagsRulesPost cmdlet invokes the POST method of the /web/api/v2.1/xdr/assets/tags/rules endpoint (Create new tag rule)

        Create new tag rule

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER AccountIds
        List of Account IDs to filter by

    .PARAMETER SiteIds
        List of Site IDs to filter by

    .PARAMETER GroupIds
        List of Group IDs to filter by

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - accountId (string) - The account ID of the tag rule.
        - conditions (object)
            Properties: operand, properties
        - createdAt (string) - The date and time when the tag rule was created.
        - createdByEmail (string) - The email of the user who created the tag rule.
        - createdById (string) - The ID of the user who created the tag rule.
        - description (string) - The description of the tag rule.
        - excludedAssets (array) - The list of excluded asset IDs.
        - id (string) - The ID of the tag rule.
        - mgmtId (string) - The management ID of the tag rule.
        - name (string) - The name of the tag rule.
        - scopes (object)
            Properties: scopeIds, scopeType
        - siteId (string) - The site ID of the tag rule.
        - status (string) - The status of the tag rule (enabled or disabled).
        - tags (array) - The list of tags associated with the rule.
        - updatedAt (string) - The date and time when the tag rule was last updated.
        - updatedByEmail (string) - The email of the user who last updated the tag rule.
        - updatedById (string) - The ID of the user who last updated the tag rule.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneXdrAssetsTagsRulesPost -WhatIf

        Shows the POST request to the /web/api/v2.1/xdr/assets/tags/rules endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/xdr/assets/tags/rules
        Required permissions : XDR Inventory.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Tags/Set-SentinelOneXdrAssetsTagsRulesPost.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1XdrAssetsTagsRulesPost')]
    param (
        [Parameter(Mandatory = $false)]
        [string[]]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string[]]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string[]]$GroupIds,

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

        $ResourceUri = "/web/api/v2.1/xdr/assets/tags/rules"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

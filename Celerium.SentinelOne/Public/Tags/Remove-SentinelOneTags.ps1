function Remove-SentinelOneTags {
<#
    .SYNOPSIS
        Delete Tags / Delete Tag by ID

    .DESCRIPTION
        Parameter set [ List ] - The Remove-SentinelOneTags cmdlet invokes the DELETE method of the /web/api/v2.1/tags endpoint (Delete Tags)

        Delete tags by given filter.

        Parameter set [ ById ] - The Remove-SentinelOneTags cmdlet invokes the DELETE method of the /web/api/v2.1/tags/{tag_id} endpoint (Delete Tag by ID)

        Delete tag by ID.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filter (object) - Filter
            Properties: accountIds, groupIds, ids, kind, name__contains, onlyParents, query, scope, siteIds, tenant, type

    .PARAMETER TagId
        Rule ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneTags -WhatIf

        Shows the DELETE request to the /web/api/v2.1/tags endpoint without sending it

    .EXAMPLE
        Remove-SentinelOneTags -TagId '1234567890' -WhatIf

        Shows the DELETE request to the /web/api/v2.1/tags/{tag_id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /web/api/v2.1/tags
        Endpoint : DELETE /web/api/v2.1/tags/{tag_id}
        Required permissions : N/A
        Optional permissions : Firewall Control.manageRulesAndTags, Network Quarantine Control.manageRulesAndTags, Ranger.manageDeviceTags

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Tags/Remove-SentinelOneTags.html
#>

    [CmdletBinding(DefaultParameterSetName = 'List', SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1Tags', 'Remove-SentinelOneTagsById', 'Remove-S1TagsById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true, ParameterSetName = 'ById')]
        [Alias('id', 'tag_id')]
        [ValidateNotNullOrEmpty()]
        [string]$TagId,

        [Parameter(Mandatory = $false, ParameterSetName = 'List')]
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

        switch ($PSCmdlet.ParameterSetName) {
            'ById' {
                $ResourceUri = "/web/api/v2.1/tags/$([System.Uri]::EscapeDataString($TagId))"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'TagId'
            }
            default {
                $ResourceUri = "/web/api/v2.1/tags"
                $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
                if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }
            }
        }

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

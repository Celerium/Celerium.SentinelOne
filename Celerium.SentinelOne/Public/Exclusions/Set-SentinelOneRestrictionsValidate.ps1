function Set-SentinelOneRestrictionsValidate {
<#
    .SYNOPSIS
        Validate Blocklist Item

    .DESCRIPTION
        The Set-SentinelOneRestrictionsValidate cmdlet invokes the POST method of the /web/api/v2.1/restrictions/validate endpoint (Validate Blocklist Item)

        Check if a hash is on the list of SentinelOne items that are "Not Allowed" or "Not Recommended". This API returns one of the following statuses:
        * Not Recommended: This item is not recommended by SentinelOne because it decreases security.
        * Not Allowed: This item can harm the product and lead to unexpected functionality. From version North Pole SP3 you are prevented from creating Not Allowed blocklist item. * None: This item is not on the list of SentinelOne items that are "Not Allowed" or "Not Recommended".

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
            Properties: osType, sha256Value, value
        - filter (object) - Filter
            Properties: accountIds, groupIds, siteIds, tenant

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRestrictionsValidate -WhatIf

        Shows the POST request to the /web/api/v2.1/restrictions/validate endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/restrictions/validate
        Required permissions : Blacklist.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Set-SentinelOneRestrictionsValidate.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RestrictionsValidate')]
    param (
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

        $ResourceUri = "/web/api/v2.1/restrictions/validate"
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

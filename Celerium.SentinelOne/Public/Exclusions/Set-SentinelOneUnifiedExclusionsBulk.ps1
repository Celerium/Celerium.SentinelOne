function Set-SentinelOneUnifiedExclusionsBulk {
<#
    .SYNOPSIS
        Create Bulk Unified Exclusion

    .DESCRIPTION
        The Set-SentinelOneUnifiedExclusionsBulk cmdlet invokes the POST method of the /web/api/v2.1/unified-exclusions/bulk endpoint (Create Bulk Unified Exclusion)

        Create Bulk Exclusions to make your Agents suppress alerts and mitigation for items that you consider to be benign or which you require for interoperability.
        IMPORTANT! Every Exclusion is a possible security hole. Do not create Exclusions unless you are sure this hash, path, certificate signer, file type, or browser is always benign.
        Of course, if you can make the Exclusion by its hash or path, that is much more secure than excluding all detections of a specific signer, file type, or browser. We do not recommend the last types for Exclusions on production endpoints. These Exclusions might be helpful in a lab or pentester group. When you create an Exclusion, make sure you set the filter to the smallest possible scope. For example, if you can exclude security for this item on a group, do not enter values for siteIds or accountIds.
        We recommend that you read "Not Recommended Exclusions and Best Practices for Exclusions.
        See the Help from the Console for more details.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (any) - Data
        - filter (object) - Filter
            Properties: scopeLevel, scopeLevelId

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUnifiedExclusionsBulk -WhatIf

        Shows the POST request to the /web/api/v2.1/unified-exclusions/bulk endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/unified-exclusions/bulk
        Required permissions : Exclusions.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Set-SentinelOneUnifiedExclusionsBulk.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UnifiedExclusionsBulk')]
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

        $ResourceUri = "/web/api/v2.1/unified-exclusions/bulk"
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

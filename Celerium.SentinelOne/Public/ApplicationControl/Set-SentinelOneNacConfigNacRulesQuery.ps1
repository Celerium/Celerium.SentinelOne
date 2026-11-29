function Set-SentinelOneNacConfigNacRulesQuery {
<#
    .SYNOPSIS
        Get paginated NAC rules

    .DESCRIPTION
        The Set-SentinelOneNacConfigNacRulesQuery cmdlet invokes the POST method of the /web/api/v2.1/nac/config/api/v1/nac/rules/query endpoint (Get paginated NAC rules)

        Retrieves a paginated list of NAC rules with optional filtering and sorting

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER PageSize
        Pagination page size

    .PARAMETER Cursor
        Cursor for pagination

    .PARAMETER Direction
        Pagination direction (FORWARD, BACKWARD)

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filters (array) - Filters
        - includeParents (boolean) - Include rules from parent scopes
        - scopeSelector (object) - Scope selector as JSON
            Properties: scopeIds, scopeType
        - sorts (array) - Sorting

    .PARAMETER AllResults
        Returns all items from the endpoint by following the pagination cursor

        When using this parameter there is no need to use the cursor parameter

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneNacConfigNacRulesQuery -WhatIf

        Shows the POST request to the /web/api/v2.1/nac/config/api/v1/nac/rules/query endpoint without sending it

    .EXAMPLE
        Set-SentinelOneNacConfigNacRulesQuery -AllResults

        Returns every item from the /web/api/v2.1/nac/config/api/v1/nac/rules/query endpoint by following the pagination cursor

    .NOTES
        Endpoint : POST /web/api/v2.1/nac/config/api/v1/nac/rules/query
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Set-SentinelOneNacConfigNacRulesQuery.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1NacConfigNacRulesQuery')]
    param (
        [Parameter(Mandatory = $false)]
        [int64]$PageSize,

        [Parameter(Mandatory = $false)]
        [string]$Cursor,

        [Parameter(Mandatory = $false)]
        [string]$Direction,

        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$AllResults,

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

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/rules/query"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            AllResults  = $AllResults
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

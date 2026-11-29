function Set-SentinelOneNacConfigNacCsvExport {
<#
    .SYNOPSIS
        Export NAC rules to CSV

    .DESCRIPTION
        The Set-SentinelOneNacConfigNacCsvExport cmdlet invokes the POST method of the /web/api/v2.1/nac/config/api/v1/nac/csv/export endpoint (Export NAC rules to CSV)

        Triggers an async CSV export of NAC rules based on filters and sorting

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - filters (array) - Filters
        - includeParents (boolean) - Include rules from parent scopes
        - scopeSelector (object) - Scope selector as JSON
            Properties: scopeIds, scopeType
        - sorts (array) - Sorting

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneNacConfigNacCsvExport -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/nac/config/api/v1/nac/csv/export endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/nac/config/api/v1/nac/csv/export
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Set-SentinelOneNacConfigNacCsvExport.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1NacConfigNacCsvExport')]
    param (
        [Parameter(Mandatory = $true)]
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

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/csv/export"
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

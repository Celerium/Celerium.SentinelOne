function Set-SentinelOneNacConfigNacCsvImport {
<#
    .SYNOPSIS
        Import CSV file uploaded

    .DESCRIPTION
        The Set-SentinelOneNacConfigNacCsvImport cmdlet invokes the POST method of the /web/api/v2.1/nac/config/api/v1/nac/csv/import endpoint (Import CSV file uploaded)

        Imports the CSV file that has been uploaded

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - etag (string) - ETag returned after upload
        - fileOperationId (string) - File operation ID
        - scope (object) - Scope selector as JSON
            Properties: scopeIds, scopeType

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneNacConfigNacCsvImport -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /web/api/v2.1/nac/config/api/v1/nac/csv/import endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/nac/config/api/v1/nac/csv/import
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationControl/Set-SentinelOneNacConfigNacCsvImport.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1NacConfigNacCsvImport')]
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

        $ResourceUri = "/web/api/v2.1/nac/config/api/v1/nac/csv/import"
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

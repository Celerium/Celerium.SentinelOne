function Set-SentinelOneExclusionsImport {
<#
    .SYNOPSIS
        Import Exclusions

    .DESCRIPTION
        The Set-SentinelOneExclusionsImport cmdlet invokes the POST method of the /web/api/v2.1/exclusions/import endpoint (Import Exclusions)

        Upload a CSV file that contains exclusion entries to import to a scope in your Management

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneExclusionsImport -WhatIf

        Shows the POST request to the /web/api/v2.1/exclusions/import endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/exclusions/import
        The multipart/form-data body of this endpoint is not supported by this function
        Required permissions : Exclusions.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Set-SentinelOneExclusionsImport.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ExclusionsImport')]
    param (
        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/exclusions/import"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

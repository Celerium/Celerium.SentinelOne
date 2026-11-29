function Set-SentinelOneRestrictionsImport {
<#
    .SYNOPSIS
        Import Blocklist Items

    .DESCRIPTION
        The Set-SentinelOneRestrictionsImport cmdlet invokes the POST method of the /web/api/v2.1/restrictions/import endpoint (Import Blocklist Items)

        Upload a CSV file that contains blocklist entries to import to a scope in your Management

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneRestrictionsImport -WhatIf

        Shows the POST request to the /web/api/v2.1/restrictions/import endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/restrictions/import
        The multipart/form-data body of this endpoint is not supported by this function
        Required permissions : Blacklist.create

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Exclusions/Set-SentinelOneRestrictionsImport.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1RestrictionsImport')]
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

        $ResourceUri = "/web/api/v2.1/restrictions/import"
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

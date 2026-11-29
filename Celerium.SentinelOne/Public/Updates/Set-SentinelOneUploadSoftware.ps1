function Set-SentinelOneUploadSoftware {
<#
    .SYNOPSIS
        Upload System Package

    .DESCRIPTION
        The Set-SentinelOneUploadSoftware cmdlet invokes the POST method of the /web/api/v2.1/upload/software endpoint (Upload System Package)

        If you have an On-Prem Management or otherwise require a manual package upload, use this command to upload an Agent package or a Management package. Then you can deploy the update (see Deploy System Package).

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUploadSoftware -WhatIf

        Shows the POST request to the /web/api/v2.1/upload/software endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/upload/software
        The multipart/form-data body of this endpoint is not supported by this function
        Required permissions : Packages.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Updates/Set-SentinelOneUploadSoftware.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UploadSoftware')]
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

        $ResourceUri = "/web/api/v2.1/upload/software"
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

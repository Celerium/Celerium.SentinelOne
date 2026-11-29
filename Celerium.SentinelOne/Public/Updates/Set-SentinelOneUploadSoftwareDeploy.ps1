function Set-SentinelOneUploadSoftwareDeploy {
<#
    .SYNOPSIS
        Deploy System Package

    .DESCRIPTION
        The Set-SentinelOneUploadSoftwareDeploy cmdlet invokes the POST method of the /web/api/v2.1/upload/software/deploy endpoint (Deploy System Package)

        If you have an On-Prem Management or you are a participant in the Beta program, you can upload a Management package and then use this command to deploy the new Management. You must first upload the package (see Upload System Package).

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneUploadSoftwareDeploy -WhatIf

        Shows the POST request to the /web/api/v2.1/upload/software/deploy endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/upload/software/deploy
        Required permissions : Packages.edit

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Updates/Set-SentinelOneUploadSoftwareDeploy.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1UploadSoftwareDeploy')]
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

        $ResourceUri = "/web/api/v2.1/upload/software/deploy"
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

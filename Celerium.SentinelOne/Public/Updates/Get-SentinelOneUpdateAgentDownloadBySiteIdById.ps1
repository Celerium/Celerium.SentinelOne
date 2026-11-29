function Get-SentinelOneUpdateAgentDownloadBySiteIdById {
<#
    .SYNOPSIS
        Download Package

    .DESCRIPTION
        The Get-SentinelOneUpdateAgentDownloadBySiteIdById cmdlet invokes the GET method of the /web/api/v2.1/update/agent/download/{site_id}/{package_id} endpoint (Download Package)

        Download a package by site_id ("sites") and filename.
        Rate limit: 2 call per minute for each user token.
        Use this command to manually deploy Agent updates that cannot be deployed with the update-software command (see Agent Actions > Update Software) or through the Console.

    .PARAMETER PackageId
        Package ID. Example: "225494730938493804".

    .PARAMETER SiteId
        Site ID. Example: "225494730938493804".

    .PARAMETER OutFile
        Saves the downloaded file to the defined path & returns the file object

        When not defined the file is returned as a byte array (or as text for a text file)

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneUpdateAgentDownloadBySiteIdById -PackageId '1234567890' -SiteId '1234567890'

        Returns the result of the /web/api/v2.1/update/agent/download/{site_id}/{package_id} endpoint

    .EXAMPLE
        Get-SentinelOneUpdateAgentDownloadBySiteIdById -PackageId '1234567890' -SiteId '1234567890' -OutFile '.\download.zip'

        Saves the file of the /web/api/v2.1/update/agent/download/{site_id}/{package_id} endpoint to the defined path

    .NOTES
        Endpoint : GET /web/api/v2.1/update/agent/download/{site_id}/{package_id}
        Required permissions : Packages.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Updates/Get-SentinelOneUpdateAgentDownloadBySiteIdById.html
#>

    [CmdletBinding()]
    [Alias('Get-S1UpdateAgentDownloadBySiteIdById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [Alias('package_id')]
        [ValidateNotNullOrEmpty()]
        [string]$PackageId,

        [Parameter(Mandatory = $true, Position = 1, ValueFromPipelineByPropertyName = $true)]
        [Alias('site_id')]
        [ValidateNotNullOrEmpty()]
        [string]$SiteId,

        [Parameter(Mandatory = $false)]
        [ValidateNotNullOrEmpty()]
        [string]$OutFile,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/update/agent/download/$([System.Uri]::EscapeDataString($SiteId))/$([System.Uri]::EscapeDataString($PackageId))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'PackageId', 'SiteId'

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($OutFile) { $InvokeParams.OutFile = $OutFile }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

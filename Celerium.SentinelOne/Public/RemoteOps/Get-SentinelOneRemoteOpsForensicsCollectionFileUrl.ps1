function Get-SentinelOneRemoteOpsForensicsCollectionFileUrl {
<#
    .SYNOPSIS
        Returns collection file download pre-signed url

    .DESCRIPTION
        The Get-SentinelOneRemoteOpsForensicsCollectionFileUrl cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/forensics/collection-file-url endpoint (Returns collection file download pre-signed url)

        Returns collection file download pre-signed url

    .PARAMETER SiteId
        Site id. Example: "225494730938493804".

    .PARAMETER AgentId
        Agent id. Example: "225494730938493804".

    .PARAMETER Signature
        Signature

    .PARAMETER SignatureType
        Signature type

    .PARAMETER UploadedTimestamp
        Uploaded timestamp

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteOpsForensicsCollectionFileUrl -SiteId '1234567890' -AgentId '1234567890' -Signature 'Example' -SignatureType 'Example' -UploadedTimestamp 'Example'

        Returns the result of the /web/api/v2.1/remote-ops/forensics/collection-file-url endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-ops/forensics/collection-file-url
        Required permissions : N/A
        Optional permissions : Remote Ops Forensics.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsCollectionFileUrl.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteOpsForensicsCollectionFileUrl')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$SiteId,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$AgentId,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Signature,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$SignatureType,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$UploadedTimestamp,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/remote-ops/forensics/collection-file-url"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters

        $InvokeParams = @{
            Method      = 'GET'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        return Invoke-SentinelOneRequest @InvokeParams

    }

    end {}

}

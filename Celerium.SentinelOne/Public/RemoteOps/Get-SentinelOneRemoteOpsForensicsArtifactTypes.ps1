function Get-SentinelOneRemoteOpsForensicsArtifactTypes {
<#
    .SYNOPSIS
        Get list of supported artifact types

    .DESCRIPTION
        The Get-SentinelOneRemoteOpsForensicsArtifactTypes cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/forensics/artifact-types endpoint (Get list of supported artifact types)

        Return a complete list of supported artifact types

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteOpsForensicsArtifactTypes

        Returns the result of the /web/api/v2.1/remote-ops/forensics/artifact-types endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-ops/forensics/artifact-types
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsArtifactTypes.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteOpsForensicsArtifactTypes')]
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

        $ResourceUri = "/web/api/v2.1/remote-ops/forensics/artifact-types"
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

function Get-SentinelOneRemoteOpsForensicsIsCollectionFile {
<#
    .SYNOPSIS
        Check if collection file exists for given storyline

    .DESCRIPTION
        The Get-SentinelOneRemoteOpsForensicsIsCollectionFile cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/forensics/is-collection-file endpoint (Check if collection file exists for given storyline)

        Check if collection file exists for given storyline

    .PARAMETER Storyline
        Storyline ID

    .PARAMETER AgentId
        Agent's ID. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteOpsForensicsIsCollectionFile -Storyline 'Example' -AgentId '1234567890'

        Returns the result of the /web/api/v2.1/remote-ops/forensics/is-collection-file endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-ops/forensics/is-collection-file
        Required permissions : Remote Ops Forensics.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsIsCollectionFile.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteOpsForensicsIsCollectionFile')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Storyline,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$AgentId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/remote-ops/forensics/is-collection-file"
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

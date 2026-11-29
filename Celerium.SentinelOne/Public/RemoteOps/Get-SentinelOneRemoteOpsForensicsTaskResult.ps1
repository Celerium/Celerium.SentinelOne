function Get-SentinelOneRemoteOpsForensicsTaskResult {
<#
    .SYNOPSIS
        Return result of collection task

    .DESCRIPTION
        The Get-SentinelOneRemoteOpsForensicsTaskResult cmdlet invokes the GET method of the /web/api/v2.1/remote-ops/forensics/task-result endpoint (Return result of collection task)

        Return result of collection task

    .PARAMETER TaskId
        Task id. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRemoteOpsForensicsTaskResult -TaskId '1234567890'

        Returns the result of the /web/api/v2.1/remote-ops/forensics/task-result endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/remote-ops/forensics/task-result
        Required permissions : Remote Ops Forensics.view
        Optional permissions : Remote Ops Forensics.viewOutput

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/RemoteOps/Get-SentinelOneRemoteOpsForensicsTaskResult.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RemoteOpsForensicsTaskResult')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$TaskId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/remote-ops/forensics/task-result"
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

function Get-SentinelOneHashesVerdict {
<#
    .SYNOPSIS
        Hash Reputation verdict

    .DESCRIPTION
        The Get-SentinelOneHashesVerdict cmdlet invokes the GET method of the /web/api/v2.1/hashes/{hash}/verdict endpoint (Hash Reputation verdict)

        [DEPRECATED] Get the verdict of the of a hash, given the required SHA1.
        A hash, either malicious or non-malicious, means it has been marked as such by the Reputation's sources.
        An unknown answer is given for hashes that are not yet known by Reputation.

    .PARAMETER Hash
        Hash

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneHashesVerdict -Hash 'da39a3ee5e6b4b0d3255bfef95601890afd80709'

        Returns the result of the /web/api/v2.1/hashes/{hash}/verdict endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/hashes/{hash}/verdict
        Required permissions : Blacklist.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Hashes/Get-SentinelOneHashesVerdict.html
#>

    [CmdletBinding()]
    [Alias('Get-S1HashesVerdict')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Hash,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/hashes/$([System.Uri]::EscapeDataString($Hash))/verdict"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Hash'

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

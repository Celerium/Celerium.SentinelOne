function Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents {
<#
    .SYNOPSIS
        Get Windows Unified Agents

    .DESCRIPTION
        The Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents cmdlet invokes the GET method of the /web/api/v2.1/identity/adservice/api/getWindowsUnifiedAgents endpoint (Get Windows Unified Agents)

        Retrieve Windows unified agents based on filter criteria

    .PARAMETER FilterInput
        Filter input for agents

    .PARAMETER AccountIds
        List of account IDs separated by comma

    .PARAMETER SiteIds
        List of site IDs separated by comma

    .PARAMETER RequestId
        Request ID

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents -FilterInput 'Example'

        Returns the result of the /web/api/v2.1/identity/adservice/api/getWindowsUnifiedAgents endpoint

    .EXAMPLE
        Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents -FilterInput 'Example' -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/identity/adservice/api/getWindowsUnifiedAgents endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/adservice/api/getWindowsUnifiedAgents
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityAdserviceWindowsUnifiedAgents.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityAdserviceWindowsUnifiedAgents')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$FilterInput,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$RequestId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/identity/adservice/api/getWindowsUnifiedAgents"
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

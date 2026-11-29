function Get-SentinelOneIdentityAdserviceCloudlinkConfigurations {
<#
    .SYNOPSIS
        Get Cloudlink Configurations

    .DESCRIPTION
        The Get-SentinelOneIdentityAdserviceCloudlinkConfigurations cmdlet invokes the GET method of the /web/api/v2.1/identity/adservice/api/getCloudlinkConfigurations endpoint (Get Cloudlink Configurations)

        Retrieve all Cloudlink configurations

    .PARAMETER AccountIds
        List of account IDs separated by comma

    .PARAMETER SiteIds
        List of site IDs separated by comma

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneIdentityAdserviceCloudlinkConfigurations

        Returns the result of the /web/api/v2.1/identity/adservice/api/getCloudlinkConfigurations endpoint

    .EXAMPLE
        Get-SentinelOneIdentityAdserviceCloudlinkConfigurations -AccountIds '1234567890'

        Returns the result of the /web/api/v2.1/identity/adservice/api/getCloudlinkConfigurations endpoint limited to the defined AccountIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/identity/adservice/api/getCloudlinkConfigurations
        Required permissions : N/A

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Identity/Get-SentinelOneIdentityAdserviceCloudlinkConfigurations.html
#>

    [CmdletBinding()]
    [Alias('Get-S1IdentityAdserviceCloudlinkConfigurations')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/identity/adservice/api/getCloudlinkConfigurations"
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

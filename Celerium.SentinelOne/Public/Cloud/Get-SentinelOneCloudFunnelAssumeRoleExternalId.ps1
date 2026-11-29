function Get-SentinelOneCloudFunnelAssumeRoleExternalId {
<#
    .SYNOPSIS
        Get AWS assume role external ID

    .DESCRIPTION
        The Get-SentinelOneCloudFunnelAssumeRoleExternalId cmdlet invokes the GET method of the /web/api/v2.1/cloud-funnel/assume-role-external-id endpoint (Get AWS assume role external ID)

        Get the AWS assume role external ID.

    .PARAMETER AccountId
        Account id. Example: "225494730938493804".

    .PARAMETER SiteId
        Site id. Example: "225494730938493804".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneCloudFunnelAssumeRoleExternalId

        Returns the result of the /web/api/v2.1/cloud-funnel/assume-role-external-id endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/cloud-funnel/assume-role-external-id
        Required permissions : Cloud Funnel.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Cloud/Get-SentinelOneCloudFunnelAssumeRoleExternalId.html
#>

    [CmdletBinding()]
    [Alias('Get-S1CloudFunnelAssumeRoleExternalId')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$AccountId,

        [Parameter(Mandatory = $false)]
        [string]$SiteId,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/cloud-funnel/assume-role-external-id"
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

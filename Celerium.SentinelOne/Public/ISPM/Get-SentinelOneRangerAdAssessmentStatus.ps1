function Get-SentinelOneRangerAdAssessmentStatus {
<#
    .SYNOPSIS
        Get Assessment Status

    .DESCRIPTION
        The Get-SentinelOneRangerAdAssessmentStatus cmdlet invokes the GET method of the /web/api/v2.1/ranger-ad/assessment-status endpoint (Get Assessment Status)

        Use the below Cloud API to get the status of the AD Assessment status for that account

    .PARAMETER SiteIds
        List of site IDs separated by comma

    .PARAMETER AccountIds
        List of account IDs separated by comma

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneRangerAdAssessmentStatus

        Returns the result of the /web/api/v2.1/ranger-ad/assessment-status endpoint

    .EXAMPLE
        Get-SentinelOneRangerAdAssessmentStatus -SiteIds '1234567890'

        Returns the result of the /web/api/v2.1/ranger-ad/assessment-status endpoint limited to the defined SiteIds scope

    .NOTES
        Endpoint : GET /web/api/v2.1/ranger-ad/assessment-status
        Required permissions : AD Exposures.View

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ISPM/Get-SentinelOneRangerAdAssessmentStatus.html
#>

    [CmdletBinding()]
    [Alias('Get-S1RangerAdAssessmentStatus')]
    param (
        [Parameter(Mandatory = $false)]
        [string]$SiteIds,

        [Parameter(Mandatory = $false)]
        [string]$AccountIds,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/ranger-ad/assessment-status"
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

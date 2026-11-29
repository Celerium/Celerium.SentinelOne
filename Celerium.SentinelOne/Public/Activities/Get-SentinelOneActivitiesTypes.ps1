function Get-SentinelOneActivitiesTypes {
<#
    .SYNOPSIS
        Get Activity Types

    .DESCRIPTION
        The Get-SentinelOneActivitiesTypes cmdlet invokes the GET method of the /web/api/v2.1/activities/types endpoint (Get Activity Types)

        Get a list of activity types. This is useful to see valid values to filter activities in other commands.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneActivitiesTypes

        Returns the result of the /web/api/v2.1/activities/types endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/activities/types
        Required permissions : Activity Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Activities/Get-SentinelOneActivitiesTypes.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ActivitiesTypes')]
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

        $ResourceUri = "/web/api/v2.1/activities/types"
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

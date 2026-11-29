function Get-SentinelOneApplicationManagementInventoryApplications {
<#
    .SYNOPSIS
        Get Endpoint Apps

    .DESCRIPTION
        The Get-SentinelOneApplicationManagementInventoryApplications cmdlet invokes the GET method of the /web/api/v2.1/application-management/inventory/applications endpoint (Get Endpoint Apps)

        Get the installed applications for a specific endpoint.
        To get the Agent ID, run "agents".

    .PARAMETER Ids
        Agent ID list. Example: "225494730938493804,225494730938493915".

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneApplicationManagementInventoryApplications -Ids '1234567890'

        Returns the result of the /web/api/v2.1/application-management/inventory/applications endpoint

    .NOTES
        Endpoint : GET /web/api/v2.1/application-management/inventory/applications
        Required permissions : Applications Page.view

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/ApplicationManagement/Get-SentinelOneApplicationManagementInventoryApplications.html
#>

    [CmdletBinding()]
    [Alias('Get-S1ApplicationManagementInventoryApplications')]
    param (
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string[]]$Ids,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/web/api/v2.1/application-management/inventory/applications"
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

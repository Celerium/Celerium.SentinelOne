function Set-SentinelOneServiceUsersDeleteServiceUsers {
<#
    .SYNOPSIS
        Bulk Delete Service Users

    .DESCRIPTION
        The Set-SentinelOneServiceUsersDeleteServiceUsers cmdlet invokes the POST method of the /web/api/v2.1/service-users/delete-service-users endpoint (Bulk Delete Service Users)

        Delete all service users that match the filter.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - data (object) - Data
        - filter (object) - Filter
            Properties: accountIds, ids, query, roleIds, siteIds

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneServiceUsersDeleteServiceUsers -WhatIf

        Shows the POST request to the /web/api/v2.1/service-users/delete-service-users endpoint without sending it

    .NOTES
        Endpoint : POST /web/api/v2.1/service-users/delete-service-users
        Required permissions : Service Users.delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Users/Set-SentinelOneServiceUsersDeleteServiceUsers.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1ServiceUsersDeleteServiceUsers')]
    param (
        [Parameter(Mandatory = $false)]
        [object]$Data,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/web/api/v2.1/service-users/delete-service-users"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

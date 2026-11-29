function Get-SentinelOneSdlSavedSearches {
<#
    .SYNOPSIS
        List saved searches

    .DESCRIPTION
        The Get-SentinelOneSdlSavedSearches cmdlet invokes the GET method of the /sdl/v2/api/saved-searches endpoint (List saved searches)

        Retrieves all saved searches visible to the current user. Saved searches allow you to persist and quickly access frequently used search queries in Event Search. Use the 'type' parameter to filter by PRIVATE (user-specific) or SHARED (visible to all users in the scope) searches.

    .PARAMETER Type
        Filter by search type. PRIVATE searches are visible only to you, while SHARED searches are visible to all users in your current scope. Defaults to PRIVATE if not specified.

        Default value: PRIVATE

        Allowed values:
        'PRIVATE', 'SHARED'

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Get-SentinelOneSdlSavedSearches

        Returns the result of the /sdl/v2/api/saved-searches endpoint

    .NOTES
        Endpoint : GET /sdl/v2/api/saved-searches
        Required permissions : SDL Search (Previously Skylight).create, SDL Search (Previously Skylight).edit, SDL Search (Previously Skylight).delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/SavedSearches/Get-SentinelOneSdlSavedSearches.html
#>

    [CmdletBinding()]
    [Alias('Get-S1SdlSavedSearches')]
    param (
        [Parameter(Mandatory = $false)]
        [ValidateSet('PRIVATE', 'SHARED')]
        [string]$Type,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $ResourceUri = "/sdl/v2/api/saved-searches"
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

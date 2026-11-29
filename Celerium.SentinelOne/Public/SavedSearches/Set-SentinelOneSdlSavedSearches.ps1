function Set-SentinelOneSdlSavedSearches {
<#
    .SYNOPSIS
        Create or update saved searches

    .DESCRIPTION
        The Set-SentinelOneSdlSavedSearches cmdlet invokes the PUT method of the /sdl/v2/api/saved-searches endpoint (Create or update saved searches)

        Create or update multiple saved searches in a single request. This endpoint allows you to save up to 100 searches at once. When a search with the same name already exists in the target scope, the 'duplicateStrategy' parameter controls the behavior: NEW_ONLY (default) skips duplicates, REPLACE overwrites existing searches, or APPEND_SUFFIX creates new searches with numeric suffixes (e.g., 'My Search (2)'). You can change the active scope using the 'S1-Scope' header to manage SHARED searches in different scopes.

        Note: A 'teamToken' query parameter will be automatically added to each search URL if it is not already present. This token ensures the searches are scoped correctly.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - duplicateStrategy (string) - How to handle searches with names that already exist in the target scope. NEW_ONLY (default) skips duplicates and marks them as SKIPPED in the response. REPL...
        - searches (array) - List of saved searches to create or update. Maximum 100 searches per request.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSdlSavedSearches -Data @{ data = @{} } -WhatIf

        Shows the PUT request to the /sdl/v2/api/saved-searches endpoint without sending it

    .NOTES
        Endpoint : PUT /sdl/v2/api/saved-searches
        Required permissions : SDL Search (Previously Skylight).create, SDL Search (Previously Skylight).edit, SDL Search (Previously Skylight).delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/SavedSearches/Set-SentinelOneSdlSavedSearches.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SdlSavedSearches')]
    param (
        [Parameter(Mandatory = $true)]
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

        $ResourceUri = "/sdl/v2/api/saved-searches"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Data'
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PUT'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PUT)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

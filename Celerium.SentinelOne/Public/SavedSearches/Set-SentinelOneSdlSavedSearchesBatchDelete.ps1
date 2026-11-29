function Set-SentinelOneSdlSavedSearchesBatchDelete {
<#
    .SYNOPSIS
        Delete saved searches

    .DESCRIPTION
        The Set-SentinelOneSdlSavedSearchesBatchDelete cmdlet invokes the POST method of the /sdl/v2/api/saved-searches/batch-delete endpoint (Delete saved searches)

        Delete multiple saved searches in a single request. You can delete up to 100 searches at once by providing their names and types. Each search name must be unique within its type (PRIVATE or SHARED) and scope. Use the 'S1-Scope' header to target SHARED searches in specific scopes.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - searches (array) - List of saved searches to delete, identified by name and type. Maximum 100 searches per request.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSdlSavedSearchesBatchDelete -Data @{ data = @{} } -WhatIf

        Shows the POST request to the /sdl/v2/api/saved-searches/batch-delete endpoint without sending it

    .NOTES
        Endpoint : POST /sdl/v2/api/saved-searches/batch-delete
        Required permissions : SDL Search (Previously Skylight).create, SDL Search (Previously Skylight).edit, SDL Search (Previously Skylight).delete

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/SavedSearches/Set-SentinelOneSdlSavedSearchesBatchDelete.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SdlSavedSearchesBatchDelete')]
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

        $ResourceUri = "/sdl/v2/api/saved-searches/batch-delete"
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

function Set-SentinelOneSdlDatatables {
<#
    .SYNOPSIS
        Create datatable

    .DESCRIPTION
        The Set-SentinelOneSdlDatatables cmdlet invokes the POST method of the /sdl/v2/api/datatables endpoint (Create datatable)

        Creates a new datatable with the given 'id' and content.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

    .PARAMETER Id
        Unique identifier for the new datatable, for example 'my-table.csv' or 'my-table.json'. The '.csv'/'.json' suffix determines how the content is interpreted; it is not inferred from a 'Content-Type' header. Must match '^[a-zA-Z0-9._-]{1,255}$' and must not already be in use.

    .PARAMETER Description
        Optional description of the datatable.

    .PARAMETER XRequestId
        Optional caller-supplied trace id. When present, it is used as the request's correlation id and is always included in the logged event attributes for this request.

    .PARAMETER S1Scope
        Optional scope override, of the form '<accountScopeId>:<siteScopeId>' or just '<accountScopeId>'. Determines whether the operation applies at global, account, or site scope.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSdlDatatables -Data @{ data = @{} } -Id '1234567890' -WhatIf

        Shows the POST request to the /sdl/v2/api/datatables endpoint without sending it

    .NOTES
        Endpoint : POST /sdl/v2/api/datatables
        Required permissions : Datatables.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Set-SentinelOneSdlDatatables.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SdlDatatables')]
    param (
        [Parameter(Mandatory = $true)]
        [object]$Data,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $false)]
        [string]$Description,

        [Parameter(Mandatory = $false)]
        [string]$XRequestId,

        [Parameter(Mandatory = $false)]
        [string]$S1Scope,

        [Parameter(Mandatory = $false)]
        [switch]$Raw
    )

    begin {

        $FunctionName   = $MyInvocation.InvocationName
        $ParameterName  = $FunctionName + '_Parameters' -replace '-','_'

    }

    process {

        Write-Verbose "[ $FunctionName ] - Running the [ $($PSCmdlet.ParameterSetName) ] parameterSet"

        $RequestHeaders = @{}
        $HasData = $false
        $RequestData = $null

        $ResourceUri = "/sdl/v2/api/datatables"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'XRequestId', 'S1Scope', 'Data'
        if ($PSBoundParameters.ContainsKey('XRequestId')) { $RequestHeaders['x-request-id'] = $XRequestId }
        if ($PSBoundParameters.ContainsKey('S1Scope')) { $RequestHeaders['S1-Scope'] = $S1Scope }
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'POST'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (POST)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

function Set-SentinelOneSdlDatatablesById {
<#
    .SYNOPSIS
        Update datatable description

    .DESCRIPTION
        The Set-SentinelOneSdlDatatablesById cmdlet invokes the PATCH method of the /sdl/v2/api/datatables/{id} endpoint (Update datatable description)

        Updates the description of an existing datatable. Does not modify content.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Unique identifier of the datatable.

    .PARAMETER Data
        Defines the request body. Accepts a hashtable, an object, or a JSON string

        Body properties:
        - description (string) - New description of the datatable. Maximum length 1000 characters.

    .PARAMETER XRequestId
        Optional caller-supplied trace id. When present, it is used as the request's correlation id and is always included in the logged event attributes for this request.

    .PARAMETER S1Scope
        Optional scope override, of the form '<accountScopeId>:<siteScopeId>' or just '<accountScopeId>'. Determines whether the operation applies at global, account, or site scope.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Set-SentinelOneSdlDatatablesById -Id '1234567890' -Data @{ data = @{} } -WhatIf

        Shows the PATCH request to the /sdl/v2/api/datatables/{id} endpoint without sending it

    .NOTES
        Endpoint : PATCH /sdl/v2/api/datatables/{id}
        Required permissions : Datatables.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Set-SentinelOneSdlDatatablesById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Set-S1SdlDatatablesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

        [Parameter(Mandatory = $true)]
        [object]$Data,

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

        $ResourceUri = "/sdl/v2/api/datatables/$([System.Uri]::EscapeDataString($Id))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'XRequestId', 'S1Scope', 'Data'
        if ($PSBoundParameters.ContainsKey('XRequestId')) { $RequestHeaders['x-request-id'] = $XRequestId }
        if ($PSBoundParameters.ContainsKey('S1Scope')) { $RequestHeaders['S1-Scope'] = $S1Scope }
        if ($PSBoundParameters.ContainsKey('Data')) { $HasData = $true; $RequestData = $Data }

        $InvokeParams = @{
            Method      = 'PATCH'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }
        if ($HasData) { $InvokeParams.Data = $RequestData }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (PATCH)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}

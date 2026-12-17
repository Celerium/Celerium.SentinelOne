function Remove-SentinelOneSdlDatatablesById {
<#
    .SYNOPSIS
        Delete datatable

    .DESCRIPTION
        The Remove-SentinelOneSdlDatatablesById cmdlet invokes the DELETE method of the /sdl/v2/api/datatables/{id} endpoint (Delete datatable)

        Permanently deletes a datatable and its content.

        This is a write function. It changes data in SentinelOne. Use -WhatIf to see the request without sending it

    .PARAMETER Id
        Unique identifier of the datatable.

    .PARAMETER XRequestId
        Optional caller-supplied trace id. When present, it is used as the request's correlation id and is always included in the logged event attributes for this request.

    .PARAMETER S1Scope
        Optional scope override, of the form '<accountScopeId>:<siteScopeId>' or just '<accountScopeId>'. Determines whether the operation applies at global, account, or site scope.

    .PARAMETER Raw
        Returns the full API response (data, pagination, & errors) instead of only the data

    .EXAMPLE
        Remove-SentinelOneSdlDatatablesById -Id '1234567890' -WhatIf

        Shows the DELETE request to the /sdl/v2/api/datatables/{id} endpoint without sending it

    .NOTES
        Endpoint : DELETE /sdl/v2/api/datatables/{id}
        Required permissions : Datatables.manage

    .LINK
        https://celerium.github.io/Celerium.SentinelOne/site/Datatables/Remove-SentinelOneSdlDatatablesById.html
#>

    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
    [Alias('Remove-S1SdlDatatablesById')]
    param (
        [Parameter(Mandatory = $true, Position = 0, ValueFromPipelineByPropertyName = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Id,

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

        $ResourceUri = "/sdl/v2/api/datatables/$([System.Uri]::EscapeDataString($Id))"
        $UriParameters = Get-SentinelOneUriParameter -BoundParameter $PSBoundParameters -Exclude 'Id', 'XRequestId', 'S1Scope'
        if ($PSBoundParameters.ContainsKey('XRequestId')) { $RequestHeaders['x-request-id'] = $XRequestId }
        if ($PSBoundParameters.ContainsKey('S1Scope')) { $RequestHeaders['S1-Scope'] = $S1Scope }

        $InvokeParams = @{
            Method      = 'DELETE'
            ResourceURI = $ResourceUri
            UriFilter   = $UriParameters
            Raw         = $Raw
        }
        if ($RequestHeaders.Count) { $InvokeParams.Headers = $RequestHeaders }

        Set-Variable -Name $ParameterName -Value $InvokeParams -Scope Global -Force -Confirm:$false -WhatIf:$false

        if ($PSCmdlet.ShouldProcess($ResourceUri, "$FunctionName (DELETE)")) {
            return Invoke-SentinelOneRequest @InvokeParams
        }

    }

    end {}

}
